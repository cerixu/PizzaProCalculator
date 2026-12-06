import XCTest
@testable import PizzaLab

final class FermentationModelTests: XCTestCase {
    func testIngredientWeightsAddUpForEveryLeavenType() {
        for kind in LeavenKind.allCases {
            var recipe = DoughRecipe()
            recipe.count = 85
            recipe.ballWeight = 307
            recipe.hydration = 68
            recipe.salt = 2.8
            recipe.oil = 2
            recipe.sugar = 1
            recipe.leaven = kind
            recipe.leavenPercent = kind == .starter ? 25 : 0.65
            recipe.starterHydration = 85

            let weighed = recipe.flourWeight + recipe.waterWeight + recipe.saltWeight
                + recipe.oilWeight + recipe.sugarWeight + recipe.yeastWeight
            XCTAssertEqual(weighed, recipe.totalWeight, accuracy: 0.01, "Ingredient sum failed for \(kind)")
        }
    }

    @MainActor func testZeroLeavenDoseMeansNoFermentationActivity() {
        let store = makeStore(leavenPercent: 0, fridgeTemperature: 4)
        XCTAssertEqual(store.currentLoadAt(hour: 24), 0, accuracy: 0.0001)
        XCTAssertEqual(store.projectedLoadAt(hour: 72), 0, accuracy: 0.0001)
    }

    @MainActor func testColdStorageSlowsTheModelComparedWithWarmStorage() {
        let cold = makeStore(leavenPercent: 0.65, fridgeTemperature: 4)
        let warm = makeStore(leavenPercent: 0.65, fridgeTemperature: 21)
        XCTAssertLessThan(cold.currentLoadAt(hour: 48), warm.currentLoadAt(hour: 48))
    }

    @MainActor func testLatestMixStartsTheThermalHistory() {
        let latestMixDate = Date.now.addingTimeInterval(-24 * 3600)
        let store = makeStore(leavenPercent: 0.65, fridgeTemperature: 4)
        store.plan.mixTemp = 23
        let latestMix = DoughEvent(stage: .mix, date: latestMixDate, environmentTemp: 21)
        let fridge = DoughEvent(stage: .fridge, date: latestMixDate.addingTimeInterval(3600), environmentTemp: 4)
        store.events = [
            DoughEvent(stage: .mix, date: latestMixDate.addingTimeInterval(-24 * 3600), doughTemp: 34, environmentTemp: 21),
            latestMix,
            fridge
        ]

        let expected = makeStore(leavenPercent: 0.65, fridgeTemperature: 4)
        expected.plan.mixTemp = 23
        expected.events = [latestMix, fridge]
        XCTAssertEqual(store.currentLoadAt(hour: 24), expected.currentLoadAt(hour: 24), accuracy: 0.001)
    }

    @MainActor func testRecordedFermentationLoadDoesNotGoBackwards() {
        let store = makeStore(leavenPercent: 0.65, fridgeTemperature: 4)
        let loads = [6.0, 12.0, 24.0, 36.0, 48.0].map { store.currentLoadAt(hour: $0) }
        for pair in zip(loads, loads.dropFirst()) {
            XCTAssertLessThanOrEqual(pair.0, pair.1 + 0.0001)
        }
    }

    @MainActor func testForecastUsesFifteenMinutePoints() {
        let store = makeStore(leavenPercent: 0.65, fridgeTemperature: 4)
        XCTAssertGreaterThan(store.forecastPoints.count, 200)
        XCTAssertEqual(store.forecastPoints[1].hour, 0.25, accuracy: 0.0001)
    }

    @MainActor func testMeasurementDoesNotReplaceTheLastProcessStage() {
        let store = makeStore(leavenPercent: 0.65, fridgeTemperature: 4)
        let measurement = DoughEvent(
            stage: .measurement,
            date: .now.addingTimeInterval(-60),
            doughTemp: 7,
            environmentTemp: 4,
            appearance: .growing,
            note: ""
        )
        store.events.append(measurement)
        XCTAssertEqual(store.latestCoreEvent?.stage, .fridge)
        XCTAssertNotEqual(store.recommendation.nextStage, .mix)
    }

    func testImportedRecipeAndPlanValuesAreBounded() {
        var recipe = DoughRecipe()
        recipe.count = 500
        recipe.ballWeight = .infinity
        recipe.hydration = -4
        recipe.flourID = "missing"
        recipe.salt = .nan
        recipe.sanitize()

        XCTAssertEqual(recipe.count, 200)
        XCTAssertEqual(recipe.ballWeight, 250)
        XCTAssertEqual(recipe.hydration, 45)
        XCTAssertEqual(recipe.flourID, "caputo-pizzeria")
        XCTAssertEqual(recipe.salt, 2.8)

        var plan = FermentationPlan()
        plan.fridgeHours = .infinity
        plan.fridgeTemp = -90
        plan.sanitize()
        XCTAssertEqual(plan.fridgeHours, 48)
        XCTAssertEqual(plan.fridgeTemp, -5)
    }

    @MainActor func testBulkRestIsAStateAndNextRecordedStageIsBalling() {
        let store = DoughStore()
        store.recipe = DoughRecipe()
        store.plan = FermentationPlan()
        store.plan.bulkMinutes = 60
        let mixDate = Date.now.addingTimeInterval(-90 * 60)
        store.events = [DoughEvent(stage: .mix, date: mixDate, doughTemp: 23, environmentTemp: 21)]

        XCTAssertEqual(store.recommendation.title, "Masa odpoczywa na blacie")
        XCTAssertEqual(store.recommendation.nextStage, .bulkRest)

        store.events.append(DoughEvent(stage: .bulkRest, date: Date.now.addingTimeInterval(-75 * 60), doughTemp: 23, environmentTemp: 21))
        XCTAssertEqual(store.recommendation.nextStage, .ball)
    }

    @MainActor func testBallingAndBoxRestAreSeparateRecordedStages() {
        let store = DoughStore()
        store.recipe = DoughRecipe()
        store.plan = FermentationPlan()
        let start = Date.now.addingTimeInterval(-3 * 3600)
        store.events = [
            DoughEvent(stage: .mix, date: start, doughTemp: 23, environmentTemp: 21),
            DoughEvent(stage: .bulkRest, date: start.addingTimeInterval(5 * 60), doughTemp: 23, environmentTemp: 21),
            DoughEvent(stage: .ball, date: start.addingTimeInterval(60 * 60), doughTemp: 22, environmentTemp: 21)
        ]

        XCTAssertEqual(store.latestCoreEvent?.stage, .ball)
        XCTAssertEqual(store.recommendation.nextStage, .ballRest)
    }

    @MainActor
    private func makeStore(leavenPercent: Double, fridgeTemperature: Double) -> DoughStore {
        let store = DoughStore()
        store.recipe = DoughRecipe()
        store.recipe.leaven = .molino
        store.recipe.leavenPercent = leavenPercent
        store.plan = FermentationPlan()
        store.plan.fridgeTemp = 4
        let mixDate = Date.now.addingTimeInterval(-50 * 3600)
        store.events = [
            DoughEvent(stage: .mix, date: mixDate, doughTemp: 23, environmentTemp: 21),
            DoughEvent(stage: .fridge, date: mixDate.addingTimeInterval(1 * 3600), doughTemp: 21, environmentTemp: fridgeTemperature)
        ]
        return store
    }
}
