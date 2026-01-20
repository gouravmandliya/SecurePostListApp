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

        if case .loaded(let posts) = viewModel.state {
            XCTAssertEqual(posts.count, 1)
        }
    }

    func test_loadPosts_emptyList() async {
        mockService.postsResult = []

        await viewModel.loadPosts()

        if case .loaded(let posts) = viewModel.state {
            XCTAssertEqual(posts.count, 0)
        }
    }

    func test_loadPosts_failure_badServerResponse() async {
        mockService.shouldFail = true
        mockService.appError = .api(.badServerResponse)
        await viewModel.loadPosts()

        if case .failed(let error) = viewModel.state {
            let appError = error as? AppError
            XCTAssertNotNil(appError)
            XCTAssertEqual(appError, AppError.api(.badServerResponse))
            XCTAssertNotNil(appError?.alertItem.message)
            XCTAssertEqual(appError?.alertItem.message, AppConstants.Alert.apiErrorMessage)
            XCTAssertEqual(appError?.alertItem.title, AppConstants.Alert.apiErrorTitle)
        } else {
            XCTFail("Expected .failed(APIError.badServerResponse)")
        }
    }
    
    func test_loadPosts_failure_decodingFailed() async {
        mockService.shouldFail = true
        mockService.appError = .api(.decodingFailed)
        await viewModel.loadPosts()
        
        if case .failed(let error) = viewModel.state {
            let appError = error as? AppError
            XCTAssertNotNil(appError)
            XCTAssertEqual(appError, AppError.api(.decodingFailed))
            XCTAssertNotNil(appError?.alertItem.message)
            XCTAssertEqual(appError?.alertItem.message, AppConstants.Alert.apiErrorMessage)
            XCTAssertEqual(appError?.alertItem.title, AppConstants.Alert.apiErrorTitle)
        } else {
            XCTFail("Expected .failed(APIError.decodingFailed)")
        }
    }
    
    func test_loadPosts_failure_noInternetConnection() async {
        mockService.shouldFail = true
        mockService.appError = .api(.noInternetConnection)
        await viewModel.loadPosts()
        
        if case .failed(let error) = viewModel.state {
            let appError = error as? AppError
            XCTAssertNotNil(appError)
            XCTAssertEqual(appError, AppError.api(.noInternetConnection))
            XCTAssertNotNil(appError?.alertItem.message)
            XCTAssertEqual(appError?.alertItem.message, AppConstants.Alert.networkMessage)
            XCTAssertEqual(appError?.alertItem.title, AppConstants.Alert.apiErrorTitle)
        } else {
            XCTFail("Expected .failed(APIError.noInternetConnection")
        }
    }
    
    func test_loadPosts_networkError() async {
        mockService.shouldFail = true
        mockService.appError = .network(.noNetwork)
        await viewModel.loadPosts()
        
        if case .failed(let error) = viewModel.state {
            let appError = error as? AppError
            XCTAssertNotNil(appError)
            XCTAssertEqual(appError, AppError.network(.noNetwork))
            XCTAssertNotNil(appError?.alertItem.message)
            XCTAssertEqual(appError?.alertItem.message, AppConstants.Alert.networkMessage)
            XCTAssertEqual(appError?.alertItem.title, AppConstants.Alert.networkTitle)
        } else {
            XCTFail("Expected .failed(AppError.network)")
        }
    }
}
