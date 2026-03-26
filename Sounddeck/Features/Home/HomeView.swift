//
//  HomeView.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import SwiftUI
import FactoryKit

struct HomeView: View {
    
    @FocusState var isSearchFocused
    
    @State var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isSearching {
                    EmptySearchState()
                } else if viewModel.showSearchingView {
                    SearchView(for: viewModel.searchQuery, onTrackSelection: viewModel.onTrackSelection)
                } else {
                    List {
                        ForEach(viewModel.tracks) { track in
                            TrackRow(track: track) {
                                viewModel.onTrackSelection(track)
                            } actionContent: {
                                Button("More", systemImage: "ellipsis") {
                                    viewModel.showMoreActions(for: track)
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Songs")
            .navigationDestination(item: $viewModel.detailAlbum) { album in
                AlbumView(for: album)
            }
        }
        .searchable(
            text: $viewModel.searchQuery,
            isPresented: $viewModel.searchIsPresented,
            placement: .navigationBarDrawer
        )
        .searchFocused($isSearchFocused)
        .onChange(of: isSearchFocused) { viewModel.isSearching = $1 }
        .onAppear(perform: viewModel.onAppear)
        .refreshable(action: viewModel.refresh)
        .safeAreaInset(edge: .bottom) {
            MiniPlayer(onTap: viewModel.onMiniPlayerTap)
        }
        .overlay(alignment: .center) {
            if viewModel.showEmptyState {
                EmptyPlayedSongsState(action: viewModel.onStartSearch)
            }
            
            if viewModel.isLoading {
                ProgressView()
                    .controlSize(.extraLarge)
            }
        }
        .sheet(isPresented: $viewModel.presentingPlayer) {
            PlayerView()
                .presentationDragIndicator(.visible)
        }
        .sheet(item: $viewModel.moreActionsTrack) { track in
            MoreActionsView(track: track) { viewModel.showAlbum(for: track) }
        }
    }
}

#Preview {
    let _ = Container.shared.localTrackService.register { @MainActor in .mock }
    let _ = Container.shared.remoteTrackService.register { @MainActor in .mock }
    
    HomeView()
}
