//
//  AppNavigatorTests.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import XCTest
import SwiftUI
@testable import SecureListApp

final class AppNavigatorTests: XCTestCase {

    private var navigator: AppNavigator!

    override func setUp() {
        super.setUp()
        navigator = AppNavigator()
    }

    override func tearDown() {
        navigator = nil
        super.tearDown()
    }

    func test_push_addsRouteToPath() {
        navigator.push(.posts(.detail(postId: 5)))
        XCTAssertEqual(navigator.path.count, 1)
    }

    func test_pop_removesLastRoute() {
        navigator.push(.posts(.detail(postId: 1)))
        navigator.pop()
        XCTAssertEqual(navigator.path.count, 0)
    }

    func test_popToRoot_clearsPath() {
        navigator.push(.posts(.detail(postId: 1)))
        navigator.push(.posts(.detail(postId: 2)))
        navigator.popToRoot()
        XCTAssertEqual(navigator.path.count, 0)
    }
}
