import Foundation
import UIKit
import CoreLocation
import Pendo

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        PendoManager.shared().setup("eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJkYXRhY2VudGVyIjoidXMiLCJrZXkiOiI3MjhhYmNhMzJkMTAzOTlhMzNmOGE5MDEzOTY4OTk4NmY1N2FiYzI0NTIyODZjYThmY2E5NzY0YjVlYWE4YzllNWE4NzNmODgwZjBiZDNjYjY5NzA3YjViNGZlODQwNGFmYmJmNTkxMWVlMzc1NTc2MDZhNWIzYzgxZDliODVjMmZjZmY1Yjc4MTUyZTJmZTVjZDM1MWIyYjhmZTNjYmFjMDI3MDI3NzM4MGE2MzAxMmE1NjVjZDI5NzdiZjNjYTkyZDIwYTUyZGQ2NWM5NDEzMDRiNzY3NzZhZTViOTcwYi44ZTM1Mjg0Y2RkYzdiNjlmMmZhODljN2E0YzFjMjMxZS5jZWM3NzYyMzI4NzgwNDFiMWVhODNjODYyYzc3M2Q0YmI4NjJkNTNjMTdjMjQxM2QzNjhhY2VlYTJkMTU0YzRhIn0.R3uFJrlWteBg158h0OJ1Ej0o8iQnRF66o6p7eWwqfakboCdCAyGQic-igHppxBwGSocetSh07xgkTQbwD0PxGqQ3oTV3asnXNoIPltoD4KENiUoAH74knGKP4NDR9kBkPNcbjzNgnQYtSXVucfmPttkF3z6mvSdJmzjOBoNAUYs")

        let visitorId = UIDevice.current.identifierForVendor?.uuidString ?? ""

        PendoManager.shared().startSession(
            visitorId,
            accountId: "",
            visitorData: [
                "carModel": "Model 3",
                "carName": "Mach Five",
                "isCarLocked": true,
                "climateMode": "Ac",
                "climateTemperature": 10,
                "valetModeEnabled": false,
                "batteryRangeMiles": 237,
                "parkingStatus": "Parked",
                "platform": "iOS",
                "locationPermissionGranted": CLLocationManager.authorizationStatus() != .denied,
                "chargeLimit": 315
            ],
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
