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
    case failed(Error?)

    static func == (lhs: LoadingState<T>, rhs: LoadingState<T>) -> Bool {
        switch (lhs, rhs) {
        case let (.failed(e1), .failed(e2)):
            let s1 = e1?.localizedDescription
            let s2 = e2?.localizedDescription
            return s1 == s2
        default:
            return false
        }
    }
}
