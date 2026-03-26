//
//  LocalTrackService.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

struct LocalTrackService: Sendable {
    var tracks: @Sendable () async throws -> [Track]
    var save: @Sendable (Track) async throws -> Void
    
    init(
        tracks: @Sendable @escaping () async throws -> [Track],
        save: @Sendable @escaping (Track) async throws -> Void
    ) {
        self.tracks = tracks
        self.save = save
    }
}
