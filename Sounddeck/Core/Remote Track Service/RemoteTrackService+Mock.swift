//
//  RemoteTrackService+Mock.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

extension RemoteTrackService {
    static let mock: RemoteTrackService = .init(
        searchTracks: { query, page, limit in
            await .init(
                currentPage: page,
                totalPages: 1,
                data: [
                    .mockPrince,
                    .mockRHCP,
                    .mockBeatles,
                    .mockMadonna,
                    .mockDaftPunk
                ]
            )
        },
        fetchTracksOfAlbum: { albumID, page, limit in
            await .init(
                currentPage: page,
                totalPages: 1,
                data: [
                    .mockDaftPunk,
                    .mockDaftPunk2,
                    .mockDaftPunk3,
                ]
            )
            
        }
    )
}
