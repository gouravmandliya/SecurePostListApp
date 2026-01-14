//
//  PostServiceMock.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

@testable import SecureListApp

final class PostServiceMock: PostFetching {

    var postsResult: [Post]?
    var postResult: Post?
    var shouldFail = false

    func fetchPosts() async throws -> [Post] {
        if shouldFail {
            throw APIError.invalidResponse
        }
        return postsResult ?? []
    }

    func fetchPost(id: Int) async throws -> Post {
        if shouldFail {
            throw APIError.invalidResponse
        }
        guard let post = postResult else {
            throw APIError.decodingFailed
        }
        return post
    }
}
