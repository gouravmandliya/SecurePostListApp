//
//  NetworkError.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 20/01/26.
//


enum NetworkError: Error, Equatable {
    case noNetwork
    
    var userMessage: String {
        switch self {
        case .noNetwork:
            return AppConstants.Alert.networkMessage
        }
    }
}
