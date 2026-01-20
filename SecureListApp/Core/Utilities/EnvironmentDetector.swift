//
//  EnvironmentDetector.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 14/01/26.
//

import Foundation

struct EnvironmentDetector {
    
    enum RuntimeEnvironment {
        case simulator
        case device
    }

    static var current: RuntimeEnvironment {
        #if targetEnvironment(simulator)
        return .simulator
        #else
        return .device
        #endif
    }
}
