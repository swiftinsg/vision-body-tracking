//
//  Challenge2ContainerView.swift
//  MapKitGeoGuesser
//
//  Created by Jia Chen Yee on 6/25/25.
//

import SwiftUI

struct Challenge2ContainerView<Content: View>: View {
    
    var technology: String
    
    @Binding var state: GameState
    
    @Binding var supplementalDescription: String?
    
    @ViewBuilder
    var content: (() -> Content)
    
    @State private var isContentVisible = true
    @State private var isCircleShrunk = false
    
    @Namespace var namespace
    
    var body: some View {
        if isContentVisible {
            ZStack(alignment: .topTrailing) {
                content()
                
                Button("Reset") {
                    withAnimation {
                        state = .failure
                        supplementalDescription = nil
                    }
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
            .mask {
                Circle()
                    .frame(width: isCircleShrunk ? 100 : 2000, height: isCircleShrunk ? 100 : 2000)
                    .matchedGeometryEffect(id: "circle", in: namespace)
            }
            .onChange(of: state) { oldValue, newValue in
                guard newValue != .playing else { return }
                withAnimation {
                    isCircleShrunk = true
                } completion: {
                    withAnimation(.bouncy) {
                        isContentVisible = false
                    }
                }
            }
        } else {
            
            Spacer()
            
            Image(systemName: state == .success ? "checkmark.circle.fill" : "xmark.circle.fill")
                .symbolRenderingMode(.multicolor)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100, height: 100)
                .matchedGeometryEffect(id: "circle", in: namespace)
            
            Text(state == .success ? "You did it!" : "Better luck next time!")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text(technology)
                .font(.title)
                .fontWeight(.medium)
            
            if let description = supplementalDescription {
                Text(description)
                    .font(.title2)
                    .multilineTextAlignment(.center)
            }
            
            Spacer()
            
            Button("Reset Experience") {
                withAnimation {
                    state = .playing
                    isContentVisible = true
                } completion: {
                    supplementalDescription = nil
                    withAnimation {
                        isCircleShrunk = false
                    }
                }
            }
            
        }
    }
}

enum GameState {
    case playing
    case success
    case failure
}

