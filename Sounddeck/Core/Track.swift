//
//  Track.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

struct Track: Identifiable, Equatable, Hashable, Sendable {
    let id: Int
    let artist: Artist
    let album: Album
    let title: String
    let duration: TimeInterval
    let artwork: URL?
    let previewURL: URL?
}

extension Track {
    /// Shared sample stream for mocks and previews (short MP3).
    static let mockPreviewURL = URL(string: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3")

    static let mockPrince = Track(
        id: 1229320478,
        artist: .mockPrince,
        album: .mockPrince,
        title: "Purple Rain",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/c1/b6/79/c1b679f5-d59d-1b3e-62ab-514de20f06c6/093624912002.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )

    static let mockRHCP = Track(
        id: 1018035687,
        artist: .mockRHCP,
        album: .mockRHCP,
        title: "Power Of Equality",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/28/6a/d8/286ad8c1-2e3d-18cb-7e3f-ab1dd0e86b47/cover.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )

    static let mockBeatles = Track(
        id: 1441164582,
        artist: .mockBeatles,
        album: .mockBeatles,
        title: "Something",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music112/v4/df/db/61/dfdb615d-47f8-06e9-9533-b96daccc029f/18UMGIM31076.rgb.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )

    static let mockMadonna = Track(
        id: 80815215,
        artist: .mockMadonna,
        album: .mockMadonna,
        title: "Like A Virgin",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/8e/80/32/8e803264-c925-14dd-3412-2d7652c3df7b/mzi.wxptosaa.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )

    static let mockDaftPunk = Track(
        id: 617154366,
        artist: .mockDaftPunk,
        album: .mockDaftPunk,
        title: "Get Lucky",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/e8/43/5f/e8435ffa-b6b9-b171-40ab-4ff3959ab661/886443919266.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )

    static let mockDaftPunk2 = Track(
        id: 617154353,
        artist: .mockDaftPunk,
        album: .mockDaftPunk,
        title: "Give Life Back to Music",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/e8/43/5f/e8435ffa-b6b9-b171-40ab-4ff3959ab661/886443919266.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )

    static let mockDaftPunk3 = Track(
        id: 617154354,
        artist: .mockDaftPunk,
        album: .mockDaftPunk,
        title: "The Game of Love",
        duration: 256,
        artwork: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/e8/43/5f/e8435ffa-b6b9-b171-40ab-4ff3959ab661/886443919266.jpg/60x60bb.jpg"),
        previewURL: mockPreviewURL
    )
}
