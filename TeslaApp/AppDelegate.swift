//
//  AppDelegate.swift
//  TeslaApp
//
//  Created for Pendo Integration
//

import Foundation
import UIKit
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        // Setup Pendo SDK
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI3MjhhYmNhMzJkMTAzOTlhMzNmOGE5MDEzOTY4OTk4NmY1N2FiYzI0NTIyODZjYThmY2E5NzY0YjVlYWE4YzllNWE4NzNmODgwZjBiZDNjYjY5NzA3YjViNGZlODQwNGFmYmJmNTkxMWVlMzc1NTc2MDZhNWIzYzgxZDliODVjMmZjZmY1Yjc4MTUyZTJmZTVjZDM1MWIyYjhmZTNjYmFjMDI3MDI3NzM4MGE2MzAxMmE1NjVjZDI5NzdiZjNjYTkyZDIwYTUyZGQ2NWM5NDEzMDRiNzY3NzZhZTViOTcwYi44ZTM1Mjg0Y2RkYzdiNjlmMmZhODljN2E0YzFjMjMxZS5jZWM3NzYyMzI4NzgwNDFiMWVhODNjODYyYzc3M2Q0YmI4NjJkNTNjMTdjMjQxM2QzNjhhY2VlYTJkMTU0YzRhIn0.R3uFJrlWteBg158h0OJ1Ej0o8iQnRF66o6p7eWwqfakboCdCAyGQic-igHppxBwGSocetSh07xgkTQbwD0PxGqQ3oTV3asnXNoIPltoD4KENiUoAH74knGKP4NDR9kBkPNcbjzNgnQYtSXVucfmPttkF3z6mvSdJmzjOBoNAUYs")

        // Generate a unique visitor ID using device identifier
        let visitorId = UIDevice.current.identifierForVendor?.uuidString ?? "unknown_device"

        // Prepare visitor data with app-specific metadata
        let visitorData: [String: Any] = [
            "vehicleModel": "Model 3",
            "vehicleName": "Mach Five",
            "lastActiveDate": ISO8601DateFormatter().string(from: Date()),
            "locationPermissionGranted": true,
            "primaryLocation": "Anna Nagar",
            "vehicleLockedStatus": true,
            "valetModeEnabled": false,
            "climateControlPreference": "Auto",
            "preferredTemperature": 24,
            "batteryRangeRemaining": 237,
            "vehicleParkingStatus": "Parked",
            "quickShortcutsConfigured": ["Charging", "Fan On", "Media Controls", "Close Charge Port"],
            "voiceCommandsUsed": false,
            "energyGenerated": 32.8,
            "selfPoweredPercentage": 100,
            "featuresAccessed": ["Controls", "Climate", "Location"]
        ]

        // Start Pendo session (B2C app - empty accountId and accountData)
        PendoManager.shared().startSession(
            visitorId,
            accountId: "",
            visitorData: visitorData,
            accountData: [:]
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
