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
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiIwMDhlZWE5NGRiNjdjYzkxMGExMGI4MmYxNWFmZmQxYjlhYTdlYjBhM2EwMDVkYjczNzU4NGFlYTI3MGYwNjg4MDMyZjBhYjA4M2QzYWMzNzQ1NTgyMjE0OGM2ZThjNTY0OTY0YjNiODFjYzBjOGU0YTFkYWM3OGY3YmQxZGMxMy4zODdmNmYwOTJkNjJiNGVkMDUzN2EyMTc2OGRlMjg3Yi43NWM0YWQ3NjE2MDZhMWFjOTg4NWMzMmMwZWUyZWFhOTUxY2I2NmM5YTViMDg4ODcyMGYyYjJmZWI5NWQwYTI3In0.CyRr8NymN9Tsi2a9apjXFu7dvrMWnPynbRXyB1Nbg4nrRmWl1x8HTMBeFQbvl1VnsHVHQ0XO0yOOo1nnkGtEai4-TUSU-QlVc8_gSa_6Ze1zq-IUuES7nQGbTyPJqoxpgOYkRe1IRvY8Gs8gZFHVUToFOOVOGSZJpmR73iEXxeU")

        // Start Pendo session with visitor and account information
        // Note: In a production app, these values would come from your authentication/user management system
        // For this demo app with hardcoded values, we're using the static values found in the views

        let visitorId = "demo-user-12345" // In production, this would be from your auth system

        PendoManager.shared().startSession(
            visitorId,
            accountId: "", // Empty for B2C apps
            visitorData: [
                // Custom visitor metadata fields
                "email": "demo@tesla.app",
                "fullName": "Demo User",
                "vehicleModel": "Model 3",
                "vehicleName": "Mach Five",
                "lastActiveDate": Int(Date().timeIntervalSince1970 * 1000),
                "hasValetMode": false,
                "homeLocation": "Anna Nagar",
                "preferredClimateMode": "Auto",
                "interiorTemperature": 24,
                "batteryRange": 237,
                "isCharging": false,
                "vehicleStatus": "Parked",
                "quickShortcuts": ["Charging", "Fan On", "Media Controls", "Close Charge Port"],
                "recentActions": ["Open Trunk", "Fan Off", "Summon"],
                "locationPermissionGranted": true,
                "energyGenerated": 0.0,
                "selfPoweredPercentage": 0
            ],
            accountData: [:] // Empty for B2C apps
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
