//
//  PostEndpoint.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 12/01/26.
//

enum PostEndpoint: Endpoint {
      case posts
      case postDetail(id: Int)

      var path: String {
          switch self {
          case .posts:
              return "/posts"
          case .postDetail(let id):
              return "/posts/\(id)"
          }
    }
    var method: HTTPMethod { .get }
}
