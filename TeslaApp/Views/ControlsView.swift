//
//  ControlsView.swift
//  TeslaApp
//
//  Created by Rathakrishnan Ramasamy on 16/07/22.
//

import SwiftUI

struct ControlsView: View {
    @Environment(\.presentationMode) var presentation
    @State private var status = false
    var body: some View {
        ScrollView{
            VStack(alignment: .leading,  spacing: 20) {
                HStack {
                    Button(action: {
                        self.presentation.wrappedValue.dismiss()
                    }){
                        GeneralButton(icon: "chevron.left")}
                    Spacer()
                }
                Text("Car Controls")
                    .font(.title)
                    .fontWeight(.semibold)
                    .padding(.top)
                
                IconButton(icon: "lock.fill", text: "Unlock Car")
                
                Divider()
                    .background(Color.white)
                    .opacity(0.4)
                CarControlsActionView()
                Divider()
                    .background(Color.white)
                    .opacity(0.4)
            }.padding()
            
            Toggle(isOn: $status){
                Text("Valet Mode")
                    .fontWeight(.semibold)
            }
            .onChange(of: status) { newValue in
                // Track valet mode toggle
                PendoManager.shared().track("valet_mode_toggled", properties: [
                    "valet_mode_enabled": String(newValue),
                    "user_id": "user_123", // Replace with actual user ID
                    "vehicle_id": "vehicle_456" // Replace with actual vehicle ID
                ])
            }
            .padding(.horizontal)
            
        }
        .frame(maxWidth:.infinity, maxHeight: .infinity)
        .background(Color.background)
        .backgroundBlur(radius: 10, opaque: true)
        .foregroundColor(Color.white)
        .navigationBarHidden(true)
        
        
    }
}

struct ControlsView_Previews: PreviewProvider {
    static var previews: some View {
        ControlsView()
    }
}


struct CarControlsActionView: View {
    var body: some View {
        VStack(spacing: 15){
            HStack(alignment: .center, spacing: 20) {
                Spacer()
                Button(action: {
                    // Track flash activated
                    PendoManager.shared().track("flash_activated", properties: [
                        "user_id": "user_123", // Replace with actual user ID
                        "vehicle_id": "vehicle_456" // Replace with actual vehicle ID
                    ])
                }) {
                    ActionItem(icon: "flashlight.on.fill", text: "Flash")
                }
                Button(action: {
                    // Track horn activated
                    PendoManager.shared().track("horn_activated", properties: [
                        "user_id": "user_123", // Replace with actual user ID
                        "vehicle_id": "vehicle_456" // Replace with actual vehicle ID
                    ])
                }) {
                    ActionItem(icon: "speaker.wave.2.fill", text: "Hank")
                }
                Button(action: {
                    // Track vehicle started
                    PendoManager.shared().track("vehicle_started", properties: [
                        "user_id": "user_123", // Replace with actual user ID
                        "vehicle_id": "vehicle_456", // Replace with actual vehicle ID
                        "start_method": "app"
                    ])
                }) {
                    ActionItem(icon: "key.fill", text: "Start")
                }
                Spacer()
            }
            .padding()

            HStack(alignment: .center, spacing: 20) {
                Spacer()
                Button(action: {
                    // Track front trunk opened
                    PendoManager.shared().track("front_trunk_opened", properties: [
                        "user_id": "user_123", // Replace with actual user ID
                        "vehicle_id": "vehicle_456" // Replace with actual vehicle ID
                    ])
                }) {
                    ActionItem(icon: "arrow.up.bin", text: "Front Trunk")
                }
                Button(action: {
                    // Track trunk opened
                    PendoManager.shared().track("trunk_opened", properties: [
                        "trunk_type": "rear",
                        "user_id": "user_123", // Replace with actual user ID
                        "vehicle_id": "vehicle_456" // Replace with actual vehicle ID
                    ])
                }) {
                    ActionItem(icon: "arrow.up.square", text: "Trunk")
                }

                Spacer()
            }
            .padding()
        }
    }
}
