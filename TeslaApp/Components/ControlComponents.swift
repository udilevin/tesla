//
//  ControlsComponents.swift
//  TeslaApp
//
//  Created by Rathakrishnan Ramasamy on 16/07/22.
//

import SwiftUI

struct IconButton: View {
    var icon: String
    var text: String
    var body: some View {
        Button(action: {
            // Track car unlocked from controls
            if text == "Unlock Car" {
                PendoManager.shared().track("car_unlocked_from_controls", properties: [
                    "source_screen": "controls",
                    "timestamp": ISO8601DateFormatter().string(from: Date())
                ])
            }
        }){
            Label(text, systemImage: icon)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 44)
        .background(Color.white.opacity(0.09))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
