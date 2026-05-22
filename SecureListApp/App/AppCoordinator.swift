//
//  AppCoordinator.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import SwiftUI

struct AppCoordinator<Content: View>: View {
    
    @StateObject private var navigator: AppNavigator
    
    let content: Content
    
    init(navigator: AppNavigator, @ViewBuilder content: () -> Content) {
        self._navigator = StateObject(wrappedValue: navigator)
        self.content = content()
    }

    var body: some View {
        NavigationStack(path: $navigator.path) {
             content
                .navigationDestination(for: AppRoute.self) { route in
                    navigator.view(for: route)
                }
        }
    }
}
