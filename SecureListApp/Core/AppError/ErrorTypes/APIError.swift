//
//  APIError.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Foundation

enum APIError: Error, Equatable {
    case noInternetConnection
    case badServerResponse
    case decodingFailed
    
    var userMessage: String {
        switch self {
        case .noInternetConnection:
            return AppConstants.Alert.networkMessage
        case .badServerResponse:
            return AppConstants.Alert.apiErrorMessage
        case .decodingFailed:
            return AppConstants.Alert.apiErrorMessage
        }
    }
}
