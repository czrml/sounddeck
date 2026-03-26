//
//  PlayerViewModel.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import Foundation
import Observation
import FactoryKit

@Observable
final class PlayerViewModel {
    
    @ObservationIgnored
    @Injected(\.playback) private var playback: PlaybackManager
    @ObservationIgnored
    @Injected(\.remoteTrackService) private var remoteTrackService: RemoteTrackService
    @ObservationIgnored
    @Injected(\.localTrackService) private var localTrackService: LocalTrackService
    
    var moreActionsTrack: Track?
    var detailAlbum: Album?
    
    private var albumTracksById: [Int: [Track]] = [:]
    
    var isSeeking = false
    var seekTime: TimeInterval = .zero
    
    var track: Track? { playback.currentTrack }
    var isPlaying: Bool { playback.isPlaying }
    var artwork: URL? { track?.artwork }
    var title: String { track?.title ?? "" }
    var artist: String { track?.artist.name ?? "" }
    
    var duration: TimeInterval { playback.duration }
    var currentTime: Double { playback.currentTime }
    var remainingTime: TimeInterval { duration - currentTime }
    var progress: Double { duration > .zero ? currentTime / duration : .zero }
    
    var isRepeating: Bool { playback.shouldRepeat }
    
    func playPause() {
        playback.togglePlayPause()
    }
    
    func previous() {
        navigateAlbum(offset: -1)
    }
    
    func next() {
        navigateAlbum(offset: 1)
    }
    
    func onToggleRepeat() {
        playback.shouldRepeat.toggle()
    }
    
    func onSliderEditing(_ isEditing: Bool) {
        if isEditing, isSeeking != isEditing {
            seekTime = currentTime
        }
        
        isSeeking = isEditing
        
        guard !isEditing else { return }
        
        playback.seek(to: seekTime)
    }
    
    func showMoreActions(for track: Track) {
        moreActionsTrack = track
    }
    
    func showAlbum(for track: Track) {
        moreActionsTrack = nil
        detailAlbum = track.album
    }
    
    private func navigateAlbum(offset: Int) {
        guard let track else { return }
        
        Task {
            do {
                let albumTracks = try await tracks(for: track.album)
                guard let currentIndex = albumTracks.firstIndex(where: { $0.id == track.id }) else { return }
                
                let nextIndex = currentIndex + offset
                guard albumTracks.indices.contains(nextIndex) else { return }
                
                let nextTrack = albumTracks[nextIndex]
                try? await localTrackService.save(nextTrack)
                playback.play(nextTrack)
            } catch {
                /* noop */
            }
        }
    }
    
    private func tracks(for album: Album) async throws -> [Track] {
        if let cachedTracks = albumTracksById[album.id], !cachedTracks.isEmpty {
            return cachedTracks
        }
        
        let paginated = try await remoteTrackService.fetchTracksOfAlbum(album, 0, 200)
        albumTracksById[album.id] = paginated.data
        
        return paginated.data
    }
}
