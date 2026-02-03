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
                PendoManager.shared().track("valet_mode_toggled", properties: [
                    "new_state": newValue ? "on" : "off",
                    "previous_state": newValue ? "off" : "on"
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
                    // Track car action executed - Flash
                    PendoManager.shared().track("car_action_executed", properties: [
                        "action_type": "Flash",
                        "source_screen": "controls"
                    ])
                }) {
                    ActionItem(icon: "flashlight.on.fill", text: "Flash")
                }
                Button(action: {
                    // Track car action executed - Hank
                    PendoManager.shared().track("car_action_executed", properties: [
                        "action_type": "Hank",
                        "source_screen": "controls"
                    ])
                }) {
                    ActionItem(icon: "speaker.wave.2.fill", text: "Hank")
                }
                Button(action: {
                    // Track car action executed - Start
                    PendoManager.shared().track("car_action_executed", properties: [
                        "action_type": "Start",
                        "source_screen": "controls"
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
                    // Track car action executed - Front Trunk
                    PendoManager.shared().track("car_action_executed", properties: [
                        "action_type": "Front Trunk",
                        "source_screen": "controls"
                    ])
                }) {
                    ActionItem(icon: "arrow.up.bin", text: "Front Trunk")
                }
                Button(action: {
                    // Track car action executed - Trunk
                    PendoManager.shared().track("car_action_executed", properties: [
                        "action_type": "Trunk",
                        "source_screen": "controls"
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
