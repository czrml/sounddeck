//
//  PlaybackManager.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import AVFoundation
import Foundation
import Observation

@Observable
@MainActor
final class PlaybackManager {
    
    @ObservationIgnored
    private let player: AVPlayer
    
    private var timeObserver: Any?
    private var audioSessionConfigured = false
    
    private(set) var currentTrack: Track?
    private(set) var currentTime: Double = .zero
    private(set) var duration: Double = .zero
    
    var shouldRepeat: Bool = false
    
    var isReadyToPlay: Bool { player.currentItem?.status == .readyToPlay }
    var isLoading: Bool { player.status != .readyToPlay || !isReadyToPlay }
    var isPlaying: Bool { player.timeControlStatus == .playing }
    var isComplete: Bool { isReadyToPlay && duration > .zero && currentTime == duration }
    
    init() {
        AVPlayer.isObservationEnabled = true
        
        self.player = AVPlayer()
        player.actionAtItemEnd = .pause
        
        addTimeObserver()
    }
    
    func addTimeObserver() {
        let interval = CMTime(value: 1, timescale: 2)
        timeObserver = player.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] time in
            guard let self else { return }
            
            MainActor.assumeIsolated {
                currentTime = time.seconds
                let itemDuration = player.currentItem?.duration.seconds
                duration = (itemDuration?.isNaN == true ? 0 : itemDuration) ?? 0
                
                if shouldRepeat, isComplete {
                    restart()
                }
            }
        }
    }
    
    func play(_ track: Track) {
        guard let url = track.previewURL else { return }
        configureAudioSessionIfNeeded()
        
        if currentTrack?.id == track.id, player.currentItem != nil {
            player.play()
            return
        }
        
        currentTrack = track
        player.replaceCurrentItem(with: AVPlayerItem(url: url))
        player.play()
        duration = track.duration
        currentTime = .zero
    }
    
    func togglePlayPause() {
        guard !isComplete else {
            restart()
            return
        }
        
        if isPlaying {
            player.pause()
        } else {
            player.play()
        }
    }
    
    func restart() {
        if player.currentItem == nil, let track = currentTrack, let url = track.previewURL {
            player.replaceCurrentItem(with: AVPlayerItem(url: url))
        }
        
        player.seek(to: .zero)
        player.play()
    }
    
    func seek(to seconds: Double) {
        let value = min(max(0, seconds), duration)
        let time = CMTime(seconds: value, preferredTimescale: 1000)
        player.seek(to: time, toleranceBefore: .zero, toleranceAfter: .zero)
        currentTime = value
    }
    
    private func configureAudioSessionIfNeeded() {
        guard !audioSessionConfigured else { return }
        
        audioSessionConfigured = true
        
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default)
            try session.setActive(true)
        } catch {
            audioSessionConfigured = false
        }
    }
}
