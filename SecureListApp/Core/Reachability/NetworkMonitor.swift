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

final class NetworkMonitor {
    var status: NetworkStatus = .connected // Assume connected initially

    static let shared = NetworkMonitor()
    
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitorQueue")

    private init() {
        monitor.pathUpdateHandler = { [weak self] path in
           self?.status = path.status == .satisfied ? .connected : .disconnected
      }
      monitor.start(queue: queue)
    }

    deinit {
        monitor.cancel()
    }
}
