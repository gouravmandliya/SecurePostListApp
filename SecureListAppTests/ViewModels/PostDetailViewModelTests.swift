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
        mockService.shouldFail = false
        mockService.postResult = Post(
            id: 10,
            title: "Detail Title",
            body: "Detail Body"
        )

        await viewModel.loadPost(id: 10)

        if case .loaded(let post) = viewModel.state {
            XCTAssertEqual(post.id, 10)
            XCTAssertEqual(post.title, "Detail Title")
            XCTAssertEqual(post.body, "Detail Body")
        }
    }

    func test_loadPost_failure_badServerResponse() async {
        mockService.shouldFail = true
        mockService.appError = .api(.badServerResponse)
        await viewModel.loadPost(id: 1)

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
    
    func test_loadPost_failure_decodingFailed() async {
        mockService.shouldFail = true
        mockService.appError = .api(.decodingFailed)
        await viewModel.loadPost(id: 1)
        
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
    
    func test_loadPost_failure_noInternetConnection() async {
        mockService.shouldFail = true
        mockService.appError = .api(.noInternetConnection)
        await viewModel.loadPost(id: 1)
        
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
    
    func test_loadPost_networkError() async {
        mockService.shouldFail = true
        mockService.appError = .network(.noNetwork)
        await viewModel.loadPost(id: 1)
        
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
