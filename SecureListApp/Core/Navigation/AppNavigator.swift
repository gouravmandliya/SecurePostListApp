//
//  AppNavigator.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Combine
import SwiftUI

class AppNavigator: ObservableObject {

    @Published var path = NavigationPath()

    func push(_ route: AppRoute) {
        path.append(route)
    }

    func pop() {
        if path.isEmpty { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}

extension AppNavigator {
    
    @ViewBuilder func view(for route: AppRoute) -> some View {
        switch route {
        case .posts(.list):
            PostListView()
        case .posts(.detail(postId: let id)):
            PostDetailView(postId: id)
        }
    }
}
