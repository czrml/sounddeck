//
//  AlbumView.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import SwiftUI
import FactoryKit

struct AlbumView: View {
    
    @State private var viewModel: AlbumViewModel
    
    init(for album: Album, showPlaying: Bool = false) {
        self.viewModel = .init(album: album, showCurrentPlayback: showPlaying)
    }
    
    var body: some View {
        List {
            Section {
                VStack(spacing: Layout.headerSpacing) {
                    ArtworkImage(size: .medium, url: viewModel.tracks.first?.artwork)
                    
                    VStack(spacing: Layout.headerTextSpacing) {
                        Text(viewModel.album.name)
                            .font(.title3.bold())
                            .multilineTextAlignment(.center)
                            .lineLimit(Layout.albumTitleLineLimit)
                        Text(viewModel.tracks.first?.artist.name ?? "")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(Layout.artistLineLimit)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(Layout.headerPadding)
                .listRowSeparator(.hidden)
            }
            
            Section {
                ForEach(viewModel.tracks) { track in
                    TrackRow(track: track) {
                        viewModel.onTrackSelection(track)
                    } actionContent: {
                        if viewModel.showCurrentPlayback(for: track) {
                            PlayingIndicator()
                        }
                    }
                    .onAppear { viewModel.onTrackAppear(track) }
                }
            }
            
            Section {
                if viewModel.isLoading {
                    ProgressView()
                        .id(UUID())
                        .frame(maxWidth: .infinity, alignment: .center)
                        .listRowSeparator(.hidden)
                }
                
                if viewModel.showError {
                    ContentUnavailableView(
                        "An error occurred while loading the album",
                        systemImage: "exclamationmark.triangle",
                        description: Text("Please try again later.")
                    )
                } else if viewModel.showEmptyState {
                    ContentUnavailableView(
                        "No tracks found",
                        systemImage: "music.note.list",
                        description: Text("This album has no available tracks right now.")
                    )
                }
            }
        }
        .listStyle(.plain)
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(viewModel.album.name)
        .onAppear(perform: viewModel.onAppear)
    }
}

private extension AlbumView {
    enum Layout {
        static let headerSpacing: CGFloat = 16
        static let headerTextSpacing: CGFloat = 8
        static let headerPadding: CGFloat = 8
        static let albumTitleLineLimit = 3
        static let artistLineLimit = 1
    }
}

#Preview {
    let _ = Container.shared.remoteTrackService.register { @MainActor in .mock }
    
    NavigationStack {
        AlbumView(for: .mockDaftPunk)
    }
}
