//
//  LoadingState.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Foundation

enum LoadingState<T: Equatable>: Equatable {
    case idle
    case loading
    case loaded(T)
    case failed(String)
}
