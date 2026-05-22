//
//  SecureListAppApp.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import SwiftUI

@main
struct SecureListApp: App {
    
    private let securityChecker: DeviceSecurityChecking = JailbreakDetector()
    private let appNavigator = AppNavigator()
    var body: some Scene {
        WindowGroup {
            switch securityChecker.check() {
            case .safe:
                AppCoordinator(navigator: appNavigator) {
                    PostListView()
                }
                .environmentObject(appNavigator)
            case .jailbroken:
                FailureContainer()
                    .alert(item: .constant(AppError.security(.deviceJailbroken).alertItem)) { item in
                        Alert(title: Text(item.title), message: Text(item.message)
                    )}
            }
        }
    }
}
