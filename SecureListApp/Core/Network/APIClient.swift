//
//  APIClient.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Foundation

protocol APIClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

final class APIClient: APIClientProtocol {

    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let request = try RequestBuilder.build(from: endpoint)
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let http = response as? HTTPURLResponse,
                  (200..<300).contains(http.statusCode) else {
                throw AppError.api(.badServerResponse)
            }
            return try JSONDecoder().decode(T.self, from: data)
        } catch let urlError as URLError where urlError.code == .notConnectedToInternet {
            throw AppError.api(.noInternetConnection)
        } catch _ as DecodingError {
            throw AppError.api(.decodingFailed)
        } catch {
            throw AppError.unknown
        }
    }
}
    
