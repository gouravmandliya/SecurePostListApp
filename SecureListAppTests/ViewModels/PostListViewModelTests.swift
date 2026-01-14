//
//  PostListViewModelTests.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import XCTest
@testable import SecureListApp

@MainActor
final class PostListViewModelTests: XCTestCase {

    private var mockService: PostServiceMock!
    private var viewModel: PostListViewModel!

    override func setUp() {
        super.setUp()
        mockService = PostServiceMock()
        viewModel = PostListViewModel(service: mockService)
    }

    override func tearDown() {
        viewModel = nil
        mockService = nil
        super.tearDown()
    }

    func test_loadPosts_success() async {
        mockService.postsResult = [
            Post(id: 1, title: "Title", body: "Body")
        ]

        await viewModel.loadPosts()

        XCTAssertEqual(
            viewModel.state,
            .loaded([Post(id: 1, title: "Title", body: "Body")])
        )
    }

    func test_loadPosts_emptyList() async {
        mockService.postsResult = []

        await viewModel.loadPosts()

        XCTAssertEqual(viewModel.state, .loaded([]))
    }

    func test_loadPosts_failure() async {
        mockService.shouldFail = true

        await viewModel.loadPosts()

        if case .failed = viewModel.state {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected failed state")
        }
    }
    
    func test_loadPosts_whenOffline_showsError() async {
        let service = PostServiceMock()
        let networkMock = NetworkMonitorMock()
        networkMock.status = .disconnected

        let viewModel = PostListViewModel(
            service: service,
            networkMonitor: networkMock
        )

        await viewModel.loadPosts()

        if case .failed(let message) = viewModel.state {
            XCTAssertEqual(message, "No internet connection")
        } else {
            XCTFail("Expected offline failure")
        }
    }
}
