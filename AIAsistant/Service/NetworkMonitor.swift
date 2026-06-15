//
//  NetworkMonitor.swift
//  AIAsistant
//
//  Created by Navneet on 11/06/26.
//

import Foundation
import Network
import Combine

final class NetworkMonitor: ObservableObject {
        
    static let shared = NetworkMonitor()
        
    private let monitor = NWPathMonitor()
    private let monitorQueue = DispatchQueue(label: "com.app.networkmonitor")
    
    @Published private(set) var isConnected: Bool = false
    @Published private(set) var connectionType: ConnectionType = .unknown
        
    enum ConnectionType: String {
        case wifi
        case cellular
        case ethernet
        case unknown
    }
        
    private init() {
        startMonitoring()
    }
    
    deinit {
        stopMonitoring()
    }
        
    func startMonitoring() {
        monitor.pathUpdateHandler = { [weak self] path in
            guard let self = self else { return }
            let isConnected = path.status == .satisfied
            let connectionType: ConnectionType
            if path.usesInterfaceType(.wifi) {
                connectionType = .wifi
            } else if path.usesInterfaceType(.cellular) {
                connectionType = .cellular
            } else if path.usesInterfaceType(.wiredEthernet) {
                connectionType = .ethernet
            } else {
                connectionType = .unknown
            }
            Task{@MainActor in
                self.isConnected = isConnected
                self.connectionType = connectionType
                NotificationCenter.default.post(name: .networkStatusChanged,object: nil,userInfo: ["isConnected": isConnected,"connectionType": connectionType.rawValue])
            }
        }
        monitor.start(queue: monitorQueue)
    }
    
    func stopMonitoring() {
        monitor.cancel()
    }
}

extension Notification.Name {
    static let networkStatusChanged = Notification.Name("networkStatusChanged")
}
