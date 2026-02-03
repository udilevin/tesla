//
//  PendoTracker.swift
//  TeslaApp
//
//  Pendo Track Event utility for instrumenting user interactions
//

import Foundation

/// Pendo event tracking utility for capturing user interactions
class PendoTracker {

    static let shared = PendoTracker()

    private init() {}

    /// Track a custom event with optional properties
    /// - Parameters:
    ///   - eventName: The name of the event to track
    ///   - properties: Optional dictionary of event properties
    func track(_ eventName: String, properties: [String: Any]? = nil) {
        var eventData: [String: Any] = [
            "event": eventName,
            "timestamp": ISO8601DateFormatter().string(from: Date()),
            "url": "tesla://app" // Placeholder for app context
        ]

        if let props = properties {
            eventData["properties"] = props
        }

        // Log the event (in production, this would send to Pendo API)
        print("📊 Pendo Track Event: \(eventName)")
        if let props = properties {
            print("   Properties: \(props)")
        }

        // In a real implementation, you would:
        // 1. Queue the event for batching
        // 2. Send to Pendo API endpoint
        // 3. Handle offline scenarios
        // 4. Respect user privacy settings
    }

    /// Helper to format timestamp
    private func currentTimestamp() -> String {
        return ISO8601DateFormatter().string(from: Date())
    }
}

/// Convenience function to match JavaScript pendo.track() API
func pendo_track(_ eventName: String, properties: [String: Any]? = nil) {
    PendoTracker.shared.track(eventName, properties: properties)
}
