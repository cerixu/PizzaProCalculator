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

            // SwiftUI's conditional accessibility selected trait is not consistently
            // exposed by XCTest on the simulator. Verify the actual destination view
            // instead, which proves that the tab interaction changed the screen.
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
}
