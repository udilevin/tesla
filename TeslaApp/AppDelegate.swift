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
        // Initialize Pendo SDK
        PendoManager.shared().setup("008eea94db67cc910a10b82f15affd1b9aa7eb0a3a005db737584aea270f0688032f0ab083d3ac37455822148c6e8c564964b3b81cc0c8e4a1dac78f7bd1dc13.387f6f092d62b4ed0537a21768de287b.75c4ad761606a1ac9885c32c0ee2eaa951cb66c9a5b0888720f2b2feb95d0a27")

        // Start Pendo session with visitor and account information
        // Using hardcoded values from the demo app codebase
        PendoManager.shared().startSession(
            "tesla_demo_user",  // Demo app doesn't have real user authentication
            accountId: "",  // Empty for B2C apps
            visitorData: [
                // Car details from ContentView.swift:136,145
                "carModel": "Model 3",
                "carName": "Mach Five",

                // Battery and status from ContentView.swift:176,182
                "batteryRange": 237,
                "carStatus": "Parked",

                // Location from ContentView.swift:246
                "currentLocation": "Anna Nagar",

                // Climate data from ContentView.swift:244 and ClimateView.swift
                "climateTemperature": 24,
                "climateMode": "Auto",

                // Energy data from SettingsView.swift:28
                "energyGenerated": 32.8,

                // Recent actions from ActionModel.swift:22-26
                "recentActions": ["Open Trunk", "Fan Off", "Summon"],

                // Quick shortcuts from ActionModel.swift:15-20
                "quickShortcuts": ["Charging", "Fan On", "Media Controls"],

                // Lock status from LockView.swift:13
                "isLocked": true,

                // Valet mode from ControlsView.swift:12
                "valetModeEnabled": false,

                // Device platform
                "devicePlatform": "iOS"
            ],
            accountData: [:]  // Empty for B2C apps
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
