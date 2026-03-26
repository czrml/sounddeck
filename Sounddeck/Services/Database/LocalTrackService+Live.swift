//
//  LocalTrackService.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation
import SwiftData

extension LocalTrackService {
    static func live(
        modelContainer: ModelContainer
    ) -> LocalTrackService {
        LocalTrackService(
            tracks: { @MainActor in
                let descriptor = FetchDescriptor<TrackModel>(sortBy: [.init(\.persistentModelID, order: .reverse)])
                return try modelContainer.mainContext.fetch(descriptor).map(\.asTrack)
            },
            save: { @MainActor track in
                let trackModel = TrackModel(from: track)
                modelContainer.mainContext.insert(trackModel)
                try modelContainer.mainContext.save()
            }
        )
    }
}
