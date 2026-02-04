//
//  AppDelegate.swift
//  TeslaApp
//
//  Created for Pendo SDK Integration
//

import Foundation
import UIKit
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Initialize Pendo SDK with License Key
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI3MjhhYmNhMzJkMTAzOTlhMzNmOGE5MDEzOTY4OTk4NmY1N2FiYzI0NTIyODZjYThmY2E5NzY0YjVlYWE4YzllNWE4NzNmODgwZjBiZDNjYjY5NzA3YjViNGZlODQwNGFmYmJmNTkxMWVlMzc1NTc2MDZhNWIzYzgxZDliODVjMmZjZmY1Yjc4MTUyZTJmZTVjZDM1MWIyYjhmZTNjYmFjMDI3MDI3NzM4MGE2MzAxMmE1NjVjZDI5NzdiZjNjYTkyZDIwYTUyZGQ2NWM5NDEzMDRiNzY3NzZhZTViOTcwYi44ZTM1Mjg0Y2RkYzdiNjlmMmZhODljN2E0YzFjMjMxZS5jZWM3NzYyMzI4NzgwNDFiMWVhODNjODYyYzc3M2Q0YmI4NjJkNTNjMTdjMjQxM2QzNjhhY2VlYTJkMTU0YzRhIn0.R3uFJrlWteBg158h0OJ1Ej0o8iQnRF66o6p7eWwqfakboCdCAyGQic-igHppxBwGSocetSh07xgkTQbwD0PxGqQ3oTV3asnXNoIPltoD4KENiUoAH74knGKP4NDR9kBkPNcbjzNgnQYtSXVucfmPttkF3z6mvSdJmzjOBoNAUYs")

        // Start Pendo session with visitor and account information
        // This is a B2C app, so accountId is empty and accountData is empty
        PendoManager.shared().startSession(
            "tesla_user_001",  // visitorId - unique identifier for the Tesla vehicle owner
            accountId: "",     // Empty for B2C apps
            visitorData: [
                // Visitor metadata fields (excluding auto-collected fields)
                "carModel": "Model 3",
                "carName": "Mach Five",
                "batteryRange": 237,
                "carStatus": "Parked",
                "isLocked": true,
                "isCharging": false,
                "interiorTemperature": 24,
                "location": "Anna Nagar",
                "valetMode": false,
                "lastUpdatedMinutesAgo": 5,
                "energyGenerated": 32.8,
                "selfPoweredPercentage": 100,
                "quickShortcuts": ["Charging", "Fan On", "Media Controls", "Close Charge Port"],
                "devicePlatform": "iOS"
            ],
            accountData: [:]   // Empty for B2C apps
        )

        return true
    }

    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if url.scheme?.range(of: "pendo") != nil {
            PendoManager.shared().initWith(url)
            return true
        }
        return false
    }
}
