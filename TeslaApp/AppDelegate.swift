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
        // TODO: Replace with actual visitor and account identifiers from your app
        PendoManager.shared().startSession(
            "VISITOR_ID",
            accountId: "ACCOUNT_ID",
            visitorData: [:],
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
