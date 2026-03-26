//
//  HomeViewModel.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import FactoryKit
import Observation
import SwiftUI

@Observable
final class HomeViewModel {
    
    @ObservationIgnored @Injected(\.remoteTrackService) var remoteTrackService
    @ObservationIgnored @Injected(\.localTrackService) var localTrackService
    @ObservationIgnored @Injected(\.playback) var playback
    
    private(set) var isLoading: Bool = true
    private(set) var tracks: [Track] = []
    
    var presentingPlayer = false
    var moreActionsTrack: Track?
    var detailAlbum: Album?
    
    var searchQuery = ""
    var searchIsPresented = false
    var isSearching = false
    
    var showEmptyState: Bool { tracks.isEmpty && !isLoading && !showSearchingView }
    var showSearchingView: Bool { isSearching || searchIsPresented }
    
    func onAppear() {
        refresh()
    }
    
    func refresh() {
        Task {
            isLoading = true
            
            let localTracks = try? await localTrackService.tracks()
            tracks = localTracks ?? []
            
            isLoading = false
        }
    }
    
    func onTrackSelection(_ track: Track) {
        withAnimation {
            searchQuery = ""
            searchIsPresented = false
            isSearching = false
        }
        
        Task { @MainActor in
            try? await localTrackService.save(track)
            refresh()
        }
        
        playback.play(track)
    }
    
    func onStartSearch() {
        withAnimation {
            isSearching = true
        }
    }
    
    func onMiniPlayerTap() {
        withAnimation {
            presentingPlayer = true
        }
    }
    
    func showMoreActions(for track: Track) {
        moreActionsTrack = track
    }
    
    func showAlbum(for track: Track) {
        moreActionsTrack = nil
        detailAlbum = track.album
    }
}
