//
//  PostsRoute.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

enum PostsRoute: Hashable {
    case list
    case detail(postId: Int)
}
