//
//  HelloWorldWithARApp.swift
//  HelloWorldWithAR
//
//  Created by Kenay on 15/07/25.
//

import SwiftUI

@main
struct HelloWorldWithARApp: App {
    @StateObject var placementSettings = PlacementSettings()
    @StateObject var sessionSettings = SessionSettings()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(placementSettings)
                .environmentObject(sessionSettings)
        }
    }
}
