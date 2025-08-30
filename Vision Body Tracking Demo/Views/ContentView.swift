//
//  ContentView.swift
//  Demo Project
//
//  Created by Jia Chen Yee on 12/06/23.
//

import SwiftUI
import AVFoundation
import UIKit
import Vision

struct ContentView: View {
    
    @Binding var state: GameState
    @Binding var supplementalDescription: String?
    
    var body: some View {
        ZStack {
            PoseTrackerView(state: $state, supplementalDescription: $supplementalDescription)
        }
        .edgesIgnoringSafeArea(.all)
    }
}
