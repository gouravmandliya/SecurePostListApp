//
//  SecureListAppUITests.swift
//  SecureListAppUITests
//
//  Created by Gourav Mandliya on 11/01/26.
//

import XCTest

final class PostFlowUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUp() {
        super.setUp()

        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDown() {
        app = nil
        super.tearDown()
    }

    func test_postListScreen_isDisplayed() {
        let navigationBar = app.navigationBars["Posts"]

        XCTAssertTrue(
            navigationBar.waitForExistence(timeout: 10),
            "Post list screen should be visible"
        )
    }

    func test_tappingPost_navigatesToDetailScreen() {
        let firstCell = app.collectionViews.cells.firstMatch

        XCTAssertTrue(
            firstCell.waitForExistence(timeout: 10),
            "Post list should load"
        )

        firstCell.tap()

        let detailTitle = app.staticTexts.firstMatch

        XCTAssertTrue(
            detailTitle.waitForExistence(timeout: 10),
            "Post detail screen should be displayed"
        )
    }

    func test_backNavigation_returnsToPostList() {
        let firstCell = app.collectionViews.cells.firstMatch
        XCTAssertTrue(firstCell.waitForExistence(timeout: 10))

        firstCell.tap()

        let backButton = app.navigationBars.buttons.element(boundBy: 0)
        XCTAssertTrue(backButton.waitForExistence(timeout: 10))

        backButton.tap()

        XCTAssertTrue(
            app.navigationBars["Posts"].exists,
            "Should return to post list screen"
        )
    }
}
