//
//  PlayingIndicator.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import SwiftUI
import FactoryKit

struct PlayingIndicator: View {
    
    @Injected(\.playback) private var playback
    
    var body: some View {
        Group {
            if playback.isPlaying {
                Image(systemName: "waveform")
                    .symbolEffect(.variableColor.iterative.dimInactiveLayers, options: .repeat(.continuous))
                    .transition(.symbolEffect)
            } else {
                Image(systemName: "waveform.low")
                    .foregroundStyle(.secondary)
                    .transition(.symbolEffect)
            }
        }
        .animation(.easeInOut, value: playback.isPlaying)
    }
}

#Preview {
    PlayingIndicator()
}


