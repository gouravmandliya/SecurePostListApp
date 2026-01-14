//
//  PostDetailViewModelTests.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import XCTest
@testable import SecureListApp

@MainActor
final class PostDetailViewModelTests: XCTestCase {

    private var mockService: PostServiceMock!
    private var viewModel: PostDetailViewModel!

    override func setUp() {
        super.setUp()
        mockService = PostServiceMock()
        viewModel = PostDetailViewModel(service: mockService)
    }

    override func tearDown() {
        viewModel = nil
        mockService = nil
        super.tearDown()
    }

    func test_loadPost_success() async {
        mockService.postResult = Post(
            id: 10,
            title: "Detail Title",
            body: "Detail Body"
        )

        await viewModel.loadPost(id: 10)

        XCTAssertEqual(
            viewModel.state,
            .loaded(
                Post(id: 10, title: "Detail Title", body: "Detail Body")
            )
        )
    }

    func test_loadPost_failure() async {
        mockService.shouldFail = true

        await viewModel.loadPost(id: 1)

        if case .failed = viewModel.state {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected failed state")
        }
    }
}
