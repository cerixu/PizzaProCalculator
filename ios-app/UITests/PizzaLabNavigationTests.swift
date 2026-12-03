import XCTest

final class PizzaLabNavigationTests: XCTestCase {
    @MainActor
    func testEveryMainTabCanBeOpened() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.buttons["Menu aplikacji"].waitForExistence(timeout: 8))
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
}
