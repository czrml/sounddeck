//
//  SearchResultResponse.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation

struct SearchResultResponse: @MainActor Decodable, Hashable, Sendable {
    let artistId: Int
    let collectionId: Int
    let trackId: Int
    let artistName: String
    let collectionName: String
    let trackName: String
    let previewUrl: URL
    let artworkUrl30: URL
    let artworkUrl60: URL
    let artworkUrl100: URL
    let releaseDate: Date
    let trackTimeMillis: Int
}

extension SearchResultResponse {
    var asTrack: Track {
        Track(
            id: trackId,
            artist: Artist(id: artistId, name: artistName),
            album: Album(id: collectionId, name: collectionName),
            title: trackName,
            duration: .init(trackTimeMillis / 1000),
            artwork: artworkUrl60,
            previewURL: previewUrl
        )
    }
}
