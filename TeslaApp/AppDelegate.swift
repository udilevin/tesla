//
//  AppDelegate.swift
//  TeslaApp
//

import Foundation
import UIKit
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI5ZDBhZGI5OTQwZjc4MGQ0MzdjODczMjJhYzIwYjIyZWJjOGIyY2EwZjI4MTkxMzg2YTBjMDQyNDRkYmI4Yjc1NjNjNTc3MWFlYjRhMzhkNmVjZTFiYTcwNDNiMmFhOTQxMmI5NmJhNzZhYzQyN2NiMzU4OTA1Mzk3OWRmYzZiNTQ0ZWYzZjgzNGE3NzE5YWNkZWUxM2ZiMzI2M2RhMGQxMWIwZTRjNWQwMGNlYWZhMGNhMTk2MjliZjM2YmQ5MWE5NzNkNmZkMjEzYTFlNjEzODAxZTg4NGJmOTAzNTljNi4yZDdjYzc4MjE4ZjQyNjNhYjc1NjAwODU4OGJkNTlhZS5kMGRmMDlmMjNhMWQ5YTVlNjkxYjQ2YzY1N2ExZjAwZjFiZTg1MTc5NThjOThlOTdkNTllYWFjMTY1ZDA0M2VkIn0.aW74t1zwd4HvWI2DgH_QCmAGP7OmzJhe0J-gApcJxnVk5eG3KFyS74EMI6Ztp7xoMlZ0RT2iYjZr7DTX4qzOhDTwld6W4vda1Vmm5fOU1D56GHB44-9MRCxE2Mu0dqEE8aL0076NMZ1o85XvLRVsWFtY0pTDzMrE4A8X64-hOEw")

        PendoManager.shared().startSession(
            "visitor-unique-id",
            accountId: "account-unique-id",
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
