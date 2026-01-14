//
//  Post.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Foundation

struct Post: Codable, Identifiable, Equatable {
    let id: Int
    let title: String
    let body: String
}
