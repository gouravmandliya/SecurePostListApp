//
//  NetworkMonitor.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import Network

enum NetworkStatus: Equatable {
    case connected
    case disconnected
}

protocol NetworkMonitoring {
    var status: NetworkStatus { get }
    func startMonitoring()
    func stopMonitoring()
}

final class NetworkMonitor: NetworkMonitoring {

    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitorQueue")

    private(set) var status: NetworkStatus = .connected

    func startMonitoring() {
        monitor.pathUpdateHandler = { [weak self] path in
            self?.status = path.status == .satisfied
                ? .connected
                : .disconnected
        }
        monitor.start(queue: queue)
    }

    func stopMonitoring() {
        monitor.cancel()
    }
}
