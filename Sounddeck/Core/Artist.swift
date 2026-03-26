//
//  Artist.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

struct Artist: Identifiable, Equatable, Hashable, Sendable {
    let id: Int
    let name: String
}

extension Artist {
    static let mockPrince: Artist = .init(id: 659587, name: "Prince")
    static let mockRHCP: Artist = .init(id: 6376838, name: "Red Hot Chili Peppers")
    static let mockBeatles: Artist = .init(id: 136975, name: "The Beatles")
    static let mockMadonna: Artist = .init(id: 20044, name: "Madonna")
    static let mockDaftPunk: Artist = .init(id: 5468295, name: "Daft Punk")
}
