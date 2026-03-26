//
//  LocalTrackService+Mock.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

extension LocalTrackService {
    static let mock: LocalTrackService = .init(
        tracks: {
            await [
                .mockPrince,
                .mockRHCP,
                .mockBeatles,
                .mockMadonna,
                .mockDaftPunk
            ]
        },
        save: { track in
            /* noop */
        }
    )
}
