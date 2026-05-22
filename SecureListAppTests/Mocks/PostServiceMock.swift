//
//  PostServiceMock.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

@testable import SecureListApp

final class PostServiceMock: PostServiceProtocol {

    var postsResult: [Post]?
    var postResult: Post?
    var shouldFail = false
    var appError: AppError = .api(.badServerResponse)

    func fetchPosts() async throws -> [Post] {
        if shouldFail {
            throw appError
        }
        return postsResult ?? []
    }

    func fetchPost(id: Int) async throws -> Post {
        if shouldFail {
            throw appError
        }
        guard let post = postResult else {
            throw appError
        }
        return post
    }
}
