//
//  AlbumViewModel.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import FactoryKit
import Observation

@Observable
final class AlbumViewModel {
    
    @ObservationIgnored @Injected(\.remoteTrackService) var remoteTrackService: RemoteTrackService
    @ObservationIgnored @Injected(\.localTrackService) var localTrackService: LocalTrackService
    @ObservationIgnored @Injected(\.playback) var playback: PlaybackManager
    
    let album: Album
    let showCurrentPlayback: Bool
    
    var page: Int = 0
    var pageSize: Int = 50
    var hasMore: Bool = true
    
    private(set) var tracks: [Track] = []
    private(set) var isLoading: Bool = false
    private(set) var showError: Bool = false
    
    var showEmptyState: Bool {
        tracks.isEmpty && !isLoading && !showError
    }
    
    init(album: Album, showCurrentPlayback: Bool = false) {
        self.album = album
        self.showCurrentPlayback = showCurrentPlayback
    }
    
    func onAppear() {
        fetchTracks()
    }
    
    func onTrackAppear(_ track: Track) {
        if track == tracks.last {
            fetchNextPage()
        }
    }
    
    func onTrackSelection(_ track: Track) {
        Task { @MainActor in
            try? await localTrackService.save(track)
        }
        
        playback.play(track)
    }
    
    func showCurrentPlayback(for track: Track) -> Bool {
        guard showCurrentPlayback else { return false }
        
        return playback.currentTrack?.id == track.id
    }
    
    func fetchTracks() {
        Task {
            isLoading = true
            showError = false
            do {
                let paginated = try await remoteTrackService.fetchTracksOfAlbum(album, page, pageSize)
                hasMore = !paginated.data.isEmpty
                tracks.append(contentsOf: paginated.data)
            } catch {
                showError = true
            }
            isLoading = false
        }
    }
    
    func fetchNextPage() {
        guard hasMore, !isLoading else { return }
        
        page += 1
        fetchTracks()
    }
}
