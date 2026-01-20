//
//  SecurityError.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 20/01/26.
//

enum SecurityError: Error, Equatable {
    case deviceJailbroken
    
    var userMessage: String {
        switch self {
        case .deviceJailbroken:
            return AppConstants.Alert.jailbreakMessage
        }
    }
}
