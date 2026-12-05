import XCTest

final class PizzaLabNavigationTests: XCTestCase {
    @MainActor
    func testEveryMainTabCanBeOpened() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.buttons["Menu aplikacji"].waitForExistence(timeout: 8))
        XCTAssertEqual(app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH %@", "main-tab-")).count, 4)
        let expectedTabs = [
            ("Ciasto", "Ciasto, po swojemu"),
            ("Fermentacja", "Fermentacja"),
            ("Nauka", "Wiedza do"),
            ("Mąki", "Poznaj swoją")
        ]
        for (title, heading) in expectedTabs {
            let tab = app.buttons["main-tab-\(title)"]
            XCTAssertTrue(tab.waitForExistence(timeout: 8), "Missing tab: \(title)")
            tab.tap()
            XCTAssertTrue(tab.isSelected, "Tab did not become selected: \(title)")
            let headingQuery = app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", heading)).firstMatch
            XCTAssertTrue(headingQuery.waitForExistence(timeout: 8), "Tab did not show its content: \(title)")
        }
    }

    @MainActor
    func testRecipeNumericKeyboardHasOneDoneButton() throws {
        let app = XCUIApplication()
        app.launch()

        let ballWeight = app.textFields["WAGA KULKI"]
        XCTAssertTrue(ballWeight.waitForExistence(timeout: 8))
        ballWeight.tap()

        let doneButton = app.buttons["Gotowe"]
        XCTAssertTrue(doneButton.waitForExistence(timeout: 4))
        XCTAssertEqual(app.buttons.matching(NSPredicate(format: "label == %@", "Gotowe")).count, 1)
        doneButton.tap()
        XCTAssertFalse(app.keyboards.firstMatch.waitForExistence(timeout: 1))
    }

    @MainActor
    func testFermentationChartRangeControlsCanBeChanged() throws {
        let app = XCUIApplication()
        app.launch()

        let fermentationTab = app.buttons["main-tab-Fermentacja"]
        XCTAssertTrue(fermentationTab.waitForExistence(timeout: 8))
        fermentationTab.tap()

        let range24 = app.buttons["fermentation-chart-range-hours24"]
        let range48 = app.buttons["fermentation-chart-range-hours48"]
        let rangeAll = app.buttons["fermentation-chart-range-all"]
        XCTAssertTrue(range24.waitForExistence(timeout: 8))
        XCTAssertTrue(range48.exists)
        XCTAssertTrue(rangeAll.exists)

        range24.tap()
        XCTAssertTrue(range24.isSelected)
        range48.tap()
        XCTAssertTrue(range48.isSelected)
        rangeAll.tap()
        XCTAssertTrue(rangeAll.isSelected)
    }

}
