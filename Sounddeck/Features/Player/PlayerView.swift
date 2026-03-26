//
//  PlayerView.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import SwiftUI

struct PlayerView: View {
    
    @State var viewModel: PlayerViewModel = .init()
    
    var body: some View {
        NavigationStack {
            VStack {
                
                Spacer()
                
                ArtworkImage(
                    size: .expanded,
                    url: viewModel.artwork
                )
                .shadow(radius: viewModel.isPlaying ? Layout.artworkShadowRadius : .zero)
                
                Spacer()
                
                VStack(alignment: .leading, spacing: Layout.contentSpacing) {
                    HStack(alignment: .lastTextBaseline, spacing: Layout.contentSpacing) {
                        VStack(alignment: .leading) {
                            Text(viewModel.title)
                                .font(.largeTitle.bold())
                            Text(viewModel.artist)
                                .font(.callout)
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                        
                        Button(
                            "Repeat",
                            systemImage: viewModel.isRepeating ? "repeat.1" : "repeat",
                            action: viewModel.onToggleRepeat
                        )
                        .font(.callout.bold())
                        .labelStyle(.iconOnly)
                        .tint(.primary)
                    }
                    
                    VStack(spacing: Layout.contentSpacing) {
                        Slider(
                            value: viewModel.isSeeking ? $viewModel.seekTime : .constant(viewModel.currentTime),
                            in: .zero...viewModel.duration,
                            onEditingChanged: viewModel.onSliderEditing
                        )
                        .tint(.primary)
                        .animation(.easeInOut, value: viewModel.isSeeking)
                        
                        HStack {
                            Text(
                                Duration.seconds(viewModel.isSeeking ? viewModel.seekTime : viewModel.currentTime)
                                    .formatted(.time(pattern: .minuteSecond))
                            )
                            
                            Spacer()
                            
                            Text(
                                Duration.seconds(viewModel.remainingTime)
                                    .formatted(.time(pattern: .minuteSecond))
                            )
                        }
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        
                    }
                    
                    HStack(spacing: Layout.controlsSpacing) {
                        Spacer()
                        Button("Previous", systemImage: "backward.end.alt.fill", action: viewModel.previous)
                            .font(.system(size: Layout.skipButtonSize, weight: .ultraLight))
                        
                        Button(action: viewModel.playPause) {
                            Label(
                                viewModel.isPlaying ? "Pause" : "Play",
                                systemImage: viewModel.isPlaying ? "pause.fill" : "play.fill"
                            )
                            .frame(width: Layout.playButtonSize, height: Layout.playButtonSize)
                            .glassEffect(.clear.interactive(), in: .circle)
                            .font(.system(size: Layout.playButtonIconSize, weight: .bold))
                        }
                        
                        Button("Previous", systemImage: "forward.end.alt.fill", action: viewModel.next)
                            .font(.system(size: Layout.skipButtonSize, weight: .ultraLight))
                        
                        Spacer()
                    }
                    .tint(.primary)
                    .labelStyle(.iconOnly)
                }
            }
            .padding(Layout.padding)
            .background {
                if let artwork = viewModel.artwork {
                    Group{
                        ArtworkImage(size: .fill, url: artwork)
                        ArtworkImage(size: .fill, url: artwork)
                            .rotationEffect(.degrees(viewModel.progress * Layout.fullRotationDegrees))
                            .animation(.linear(duration: Layout.rotationAnimationDuration), value: viewModel.progress)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea()
                    .blur(radius: Layout.backgroundBlurRadius)
                    .opacity(Layout.backgroundOpacity)
                }
            }
            .toolbar {
                ToolbarItem {
                    if let track = viewModel.track {
                        Button("More", systemImage: "ellipsis") {
                            viewModel.showMoreActions(for: track)
                        }
                    }
                }
            }
            .navigationDestination(item: $viewModel.detailAlbum) { album in
                AlbumView(for: album, showPlaying: true)
            }
        }
        .sheet(item: $viewModel.moreActionsTrack) { track in
            MoreActionsView(track: track) { viewModel.showAlbum(for: track) }
        }
    }
}

extension PlayerView {
    enum Layout {
        static let padding: CGFloat = 24
        static let contentSpacing: CGFloat = 4
        static let controlsSpacing: CGFloat = 28
        static let artworkShadowRadius: CGFloat = 4
        static let skipButtonSize: CGFloat = 18
        static let playButtonSize: CGFloat = 72
        static let playButtonIconSize: CGFloat = 28
        static let fullRotationDegrees: CGFloat = 360
        static let rotationAnimationDuration: TimeInterval = 1
        static let backgroundBlurRadius: CGFloat = 32
        static let backgroundOpacity: CGFloat = 0.25
        static let trackStartTime: TimeInterval = 0
    }
}

enum PlayerAnimationIDs {
    case transition
    case artwork
    case title
}

#Preview {
    PlayerView()
}
