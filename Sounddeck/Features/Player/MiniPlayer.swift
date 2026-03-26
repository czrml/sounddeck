//
//  MiniPlayer.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import SwiftUI
import FactoryKit
import AVFoundation

struct MiniPlayer: View {
    
    @Injected(\.playback) var playback
    
    let onTap: () -> Void
    
    var body: some View {
        if let track = playback.currentTrack {
            TrackRow(track: track, compactSize: true, action: onTap) {
                Group {
                    if playback.isLoading {
                        ProgressView()
                    } else if playback.isComplete {
                        Button("Restart", systemImage: "backward.end.fill", action: playback.restart)
                    } else {
                        Button(
                            playback.isPlaying ? "Pause" : "Play",
                            systemImage: playback.isPlaying ? "pause.fill" : "play.fill",
                            action: playback.togglePlayPause
                        )
                    }
                }
                .disabled(!playback.isReadyToPlay)
            }
            .animation(.interpolatingSpring, value: playback.isPlaying)
            .padding(.vertical, Layout.verticalPadding)
            .padding(.horizontal, Layout.horizontalPadding)
            .glassEffect(.regular.interactive(), in: .containerRelative)
            .padding(Layout.outerPadding)
            
            // TODO: Add swipe down to dismiss
        }
    }
}

private extension MiniPlayer {
    enum Layout {
        static let verticalPadding: CGFloat = 8
        static let horizontalPadding: CGFloat = 16
        static let outerPadding: CGFloat = 16
    }
}

#Preview {
    MiniPlayer {
        /* noop */
    }
}
