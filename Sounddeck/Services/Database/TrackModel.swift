//
//  TrackModel.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation
import SwiftData

@Model
final class TrackModel {
    @Attribute(.unique)
    var id: Int
    var artistID: Int
    var artistName: String
    var albumID: Int
    var albumName: String
    var title: String
    var duration: TimeInterval
    var artwork: URL?
    var previewURL: URL?
    
    init(
        id: Int,
        artistID: Int,
        artistName: String,
        albumID: Int,
        albumName: String,
        title: String,
        duration: TimeInterval,
        artwork: URL? = nil,
        previewURL: URL? = nil
    ) {
        self.id = id
        self.artistID = artistID
        self.artistName = artistName
        self.albumID = albumID
        self.albumName = albumName
        self.title = title
        self.duration = duration
        self.artwork = artwork
        self.previewURL = previewURL
    }
}

extension TrackModel {
    convenience init(from track: Track) {
        self.init(
            id: track.id,
            artistID: track.artist.id,
            artistName: track.artist.name,
            albumID: track.album.id,
            albumName: track.album.name,
            title: track.title,
            duration: track.duration,
            artwork: track.artwork,
            previewURL: track.previewURL
        )
    }
    
    var asTrack: Track {
        Track(
            id: id,
            artist: Artist(id: artistID, name: artistName),
            album: Album(id: albumID, name: albumName),
            title: title,
            duration: duration,
            artwork: artwork,
            previewURL: previewURL
        )
    }
}
