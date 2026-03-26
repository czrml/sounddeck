//
//  RemoteTrackService.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

struct RemoteTrackService: Sendable {
    var searchTracks: @Sendable (_ query: String, _ page: Int, _ limit: Int) async throws -> Paginated<Track>
    var fetchTracksOfAlbum: @Sendable (_ album: Album, _ page: Int, _ limit: Int) async throws -> Paginated<Track>
    
    init(
        searchTracks: @escaping @Sendable (_ query: String, _ page: Int, _ limit: Int) async throws -> Paginated<Track>,
        fetchTracksOfAlbum: @escaping @Sendable (_ album: Album, _ page: Int, _ limit: Int) async throws -> Paginated<Track>
    ) {
        self.searchTracks = searchTracks
        self.fetchTracksOfAlbum = fetchTracksOfAlbum
    }
}
