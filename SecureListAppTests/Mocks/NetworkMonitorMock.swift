//
//  NetworkMonitorMock.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 12/01/26.
//

@testable import SecureListApp

final class NetworkMonitorMock: NetworkMonitoring {

    var status: NetworkStatus = .connected

    func startMonitoring() {}
    func stopMonitoring() {}
}
