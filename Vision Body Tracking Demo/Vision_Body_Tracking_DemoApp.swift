//
//  Vision_Body_Tracking_DemoApp.swift
//  Vision Body Tracking Demo
//
//  Created by Jia Chen Yee on 6/27/25.
//

import SwiftUI

@main
struct Vision_Body_Tracking_DemoApp: App {
    
    @State private var gameState = GameState.playing
    
    @State private var supplementalDescription: String?
    
    var body: some Scene {
        WindowGroup {
            Challenge2ContainerView(technology: "Vision & Machine Learning",
                                    state: $gameState,
                                    supplementalDescription: $supplementalDescription) {
                ContentView(state: $gameState, supplementalDescription: $supplementalDescription)
            }
        }
    }
}
