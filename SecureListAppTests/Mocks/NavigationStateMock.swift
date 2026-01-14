//
//  NavigationStateMock.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

@testable import SecureListApp
import SwiftUI

@MainActor
final class NavigationStateMock: AppNavigator {

    var didAppendRoute = false
    var didPop = false

    override var path: NavigationPath {
        didSet {
            didAppendRoute = true
        }
    }

    func markPop() {
        didPop = true
    }
}
