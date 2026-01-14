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
    
    var body: some Scene {
        WindowGroup {
            switch securityChecker.check() {
            case .safe:
                AppCoordinator()
            case .jailbroken:
                JailbreakAlertView()
            }
        }
    }
}
