//
//  JailbreakDetector.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Foundation

protocol DeviceSecurityChecking {
    func check() -> JailbreakStatus
}

final class JailbreakDetector: DeviceSecurityChecking {

    func check() -> JailbreakStatus {
        let paths = [
            "/Applications/Cydia.app",
            "/bin/bash",
            "/usr/sbin/sshd",
            "/lib/apt"
        ]
        
        if EnvironmentDetector.current == .simulator {
            return .safe
        } else {
            for path in paths where FileManager.default.fileExists(atPath: path) {
                return .jailbroken
            }
        }
        return .safe
    }
}
