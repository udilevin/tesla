//
//  AppDelegate.swift
//  TeslaApp
//
//  Pendo SDK Integration
//

import Foundation
import UIKit
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Initialize Pendo SDK
        PendoManager.shared().setup("008eea94db67cc910a10b82f15affd1b9aa7eb0a3a005db737584aea270f0688032f0ab083d3ac37455822148c6e8c564964b3b81cc0c8e4a1dac78f7bd1dc13.387f6f092d62b4ed0537a21768de287b.75c4ad761606a1ac9885c32c0ee2eaa951cb66c9a5b0888720f2b2feb95d0a27")

        // Start Pendo session with visitor and account information
        // This demo app doesn't have user authentication, so using demo visitor ID
        let visitorId = "demo-visitor-001"
        let accountId = "tesla-demo-account"

        // Gather device information
        let deviceType = UIDevice.current.userInterfaceIdiom == .pad ? "iPad" : "iPhone"
        let iosVersion = UIDevice.current.systemVersion
        let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"

        // Vehicle information from the demo app (hardcoded values from ContentView.swift)
        let carModel = "Model 3"
        let carName = "Mach Five"
        let batteryLevel = 75
        let estimatedRange = 237

        PendoManager.shared().startSession(
            visitorId,
            accountId: accountId,
            visitorData: [
                "id": visitorId,
                "deviceType": deviceType,
                "iosVersion": iosVersion,
                "appVersion": appVersion,
                "carModel": carModel,
                "carName": carName,
                "batteryLevel": batteryLevel,
                "estimatedRange": estimatedRange,
                "sessionStartTime": Date().timeIntervalSince1970
            ],
            accountData: [
                "id": accountId,
                "name": "Tesla Demo Account"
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
