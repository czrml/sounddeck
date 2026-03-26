//
//  Album.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

struct Album: Identifiable, Equatable, Hashable, Sendable {
    let id: Int
    let name: String
}

extension Album {
    static let mockPrince: Album = .init(id: 1229320468, name: "Purple Rain (Deluxe Expanded Edition) [2015 Paisley Park Remaster]")
    static let mockRHCP: Album = .init(id: 1018035341, name: "Flammable: Tribute to the Red Hot Chili Peppers")
    static let mockBeatles: Album = .init(id: 1441164426, name: "Abbey Road (Remastered)")
    static let mockMadonna: Album = .init(id: 80815235, name: "Like a Virgin")
    static let mockDaftPunk: Album = .init(id: 617154241, name: "Random Access Memories")
}
