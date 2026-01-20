//
//  AppError.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 20/01/26.
//

import Foundation

enum AppError: Error, Equatable {
    case network(NetworkError)
    case api(APIError)
    case security(SecurityError)
    case unknown
}

extension AppError {

    var alertItem: AlertItem {
        switch self {
            
        case .network(let error):
            return AlertItem(
                title: AppConstants.Alert.networkTitle,
                message: error.userMessage
            )
            
        case .api(let error):
            return AlertItem(
                title: AppConstants.Alert.apiErrorTitle,
                message: error.userMessage
            )
            
        case .security(let error):
            return AlertItem(
                title: AppConstants.Alert.jailbreakTitle,
                message: error.userMessage
            )
        case .unknown:
            return AlertItem(
                title: AppConstants.Alert.genericErrorTitle,
                message: AppConstants.Alert.genericErrorMessage
            )
        }
    }
}
