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
                // Track valet mode toggled
                pendo_track("valet_mode_toggled", properties: [
                    "valet_mode_enabled": newValue,
                    "previous_status": !newValue,
                    "timestamp": ISO8601DateFormatter().string(from: Date())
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
                    // Track car control action
                    pendo_track("car_control_action_triggered", properties: [
                        "control_action": "Flash",
                        "action_location": "top_row",
                        "timestamp": ISO8601DateFormatter().string(from: Date())
                    ])
                }) {
                    ActionItem(icon: "flashlight.on.fill", text: "Flash")
                }
                Button(action: {
                    // Track car control action
                    pendo_track("car_control_action_triggered", properties: [
                        "control_action": "Hank",
                        "action_location": "top_row",
                        "timestamp": ISO8601DateFormatter().string(from: Date())
                    ])
                }) {
                    ActionItem(icon: "speaker.wave.2.fill", text: "Hank")
                }
                Button(action: {
                    // Track car control action
                    pendo_track("car_control_action_triggered", properties: [
                        "control_action": "Start",
                        "action_location": "top_row",
                        "timestamp": ISO8601DateFormatter().string(from: Date())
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
                    // Track car control action
                    pendo_track("car_control_action_triggered", properties: [
                        "control_action": "Front Trunk",
                        "action_location": "bottom_row",
                        "timestamp": ISO8601DateFormatter().string(from: Date())
                    ])
                }) {
                    ActionItem(icon: "arrow.up.bin", text: "Front Trunk")
                }
                Button(action: {
                    // Track car control action
                    pendo_track("car_control_action_triggered", properties: [
                        "control_action": "Trunk",
                        "action_location": "bottom_row",
                        "timestamp": ISO8601DateFormatter().string(from: Date())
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
