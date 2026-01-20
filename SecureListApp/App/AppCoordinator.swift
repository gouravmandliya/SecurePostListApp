//
//  AppCoordinator.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import SwiftUI

struct AppCoordinator: View {

    @StateObject private var navigator: AppNavigator = AppNavigator()
    
    var body: some View {
        NavigationStack(path: $navigator.path) {
            PostListView(navigator: navigator)
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .posts(.list):
                        PostListView(navigator: navigator)
                    case .posts(.detail(postId: let postId)):
                        PostDetailView(postId: postId, navigator: navigator)
                    }
            }
        }
    }
}
