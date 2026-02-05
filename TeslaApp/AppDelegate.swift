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
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI5ZDBhZGI5OTQwZjc4MGQ0MzdjODczMjJhYzIwYjIyZWJjOGIyY2EwZjI4MTkxMzg2YTBjMDQyNDRkYmI4Yjc1NjNjNTc3MWFlYjRhMzhkNmVjZTFiYTcwNDNiMmFhOTQxMmI5NmJhNzZhYzQyN2NiMzU4OTA1Mzk3OWRmYzZiNTQ0ZWYzZjgzNGE3NzE5YWNkZWUxM2ZiMzI2M2RhMGQxMWIwZTRjNWQwMGNlYWZhMGNhMTk2MjliZjM2YmQ5MWE5NzNkNmZkMjEzYTFlNjEzODAxZTg4NGJmOTAzNTljNi4yZDdjYzc4MjE4ZjQyNjNhYjc1NjAwODU4OGJkNTlhZS5kMGRmMDlmMjNhMWQ5YTVlNjkxYjQ2YzY1N2ExZjAwZjFiZTg1MTc5NThjOThlOTdkNTllYWFjMTY1ZDA0M2VkIn0.aW74t1zwd4HvWI2DgH_QCmAGP7OmzJhe0J-gApcJxnVk5eG3KFyS74EMI6Ztp7xoMlZ0RT2iYjZr7DTX4qzOhDTwld6W4vda1Vmm5fOU1D56GHB44-9MRCxE2Mu0dqEE8aL0076NMZ1o85XvLRVsWFtY0pTDzMrE4A8X64-hOEw")

        // Start Pendo session with visitor and account information
        // For B2B apps, both visitor and account data are required
        PendoManager.shared().startSession(
            "user_tesla_12345",      // Visitor ID - unique identifier for the user
            accountId: "tesla_account_001",  // Account ID - unique identifier for the organization/company
            visitorData: [
                // User identification
                "userId": "user_tesla_12345",
                "email": "user@example.com",

                // Vehicle information
                "carModel": "Model 3",
                "carName": "Mach Five",
                "carStatus": "Parked",

                // Vehicle state
                "batteryLevel": 75,
                "isCarLocked": true,

                // Location
                "location": "Chennai, India",
                "locationPermissionGranted": true,

                // Climate settings
                "climateTemperature": 24,
                "climateMode": "Auto",

                // Settings
                "valetModeEnabled": false,

                // Usage tracking
                "featuresUsed": ["Climate", "Lock", "Location"],

                // App version
                "appVersion": "1.0.0"
            ],
            accountData: [
                // Account/Organization information for B2B tracking
                "accountName": "Tesla Motors",
                "plan": "Premium",
                "numberOfVehicles": 1
            ]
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
