import Foundation
import UIKit
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Initialize Pendo SDK with License Key
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI5ZDBhZGI5OTQwZjc4MGQ0MzdjODczMjJhYzIwYjIyZWJjOGIyY2EwZjI4MTkxMzg2YTBjMDQyNDRkYmI4Yjc1NjNjNTc3MWFlYjRhMzhkNmVjZTFiYTcwNDNiMmFhOTQxMmI5NmJhNzZhYzQyN2NiMzU4OTA1Mzk3OWRmYzZiNTQ0ZWYzZjgzNGE3NzE5YWNkZWUxM2ZiMzI2M2RhMGQxMWIwZTRjNWQwMGNlYWZhMGNhMTk2MjliZjM2YmQ5MWE5NzNkNmZkMjEzYTFlNjEzODAxZTg4NGJmOTAzNTljNi4yZDdjYzc4MjE4ZjQyNjNhYjc1NjAwODU4OGJkNTlhZS5kMGRmMDlmMjNhMWQ5YTVlNjkxYjQ2YzY1N2ExZjAwZjFiZTg1MTc5NThjOThlOTdkNTllYWFjMTY1ZDA0M2VkIn0.aW74t1zwd4HvWI2DgH_QCmAGP7OmzJhe0J-gApcJxnVk5eG3KFyS74EMI6Ztp7xoMlZ0RT2iYjZr7DTX4qzOhDTwld6W4vda1Vmm5fOU1D56GHB44-9MRCxE2Mu0dqEE8aL0076NMZ1o85XvLRVsWFtY0pTDzMrE4A8X64-hOEw")

        // Generate visitor ID - in production this would come from user authentication system
        let visitorId = "tesla_user_\(UUID().uuidString.lowercased())"

        // Generate account ID for B2B - in production this would come from company/organization system
        let accountId = "tesla_company_\(UUID().uuidString.lowercased())"

        // Start Pendo session with visitor and account information
        // Using actual data extracted from the Tesla app codebase
        PendoManager.shared().startSession(
            visitorId,
            accountId: accountId,
            visitorData: [
                // Tesla vehicle information from ContentView.swift
                "vehicleModel": "Model 3",
                "vehicleName": "Mach Five",
                "batteryLevel": 75,
                "batteryRange": 237,

                // Vehicle status from various views
                "isVehicleLocked": true,
                "isCharging": false,
                "climateTemperature": 24,
                "isClimateActive": true,

                // Location data from LocationView.swift
                "vehicleLocation": "19.017616,72.856165",
                "locationPermissionGranted": true,

                // Features used from ActionModel.swift
                "featuresUsed": ["Charging", "Climate", "Lock Controls", "Media Controls"],

                // Device information
                "deviceId": UIDevice.current.identifierForVendor?.uuidString ?? "unknown_device",

                // App usage data
                "lastAppUsage": ISO8601DateFormatter().string(from: Date()),

                // Version information
                "appVersion": Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
            ],
            accountData: [
                // Company/Organization data for B2B context
                "companyName": "Tesla Motors",
                "tier": "premium",
                "region": "US"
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