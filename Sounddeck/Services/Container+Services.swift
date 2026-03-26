//
//  Container+Services.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation
import FactoryKit
import SwiftData

typealias Injected = FactoryKit.Injected
typealias Container = FactoryKit.Container

extension Container {
    var decoder: Factory<JSONDecoder> {
        Factory(self) {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return decoder
        }
        .scope(.singleton)
    }
    
    var networkClient: Factory<NetworkClient> {
        Factory(self) { @MainActor in
            NetworkClient(
                session: .shared,
                decoder: Self.shared.decoder()
            )
        }
        .scope(.singleton)
    }
    
    var remoteTrackService: Factory<RemoteTrackService> {
        Factory(self) { @MainActor in
                .live(
                    client: Self.shared.networkClient(),
                    baseURL: .init(string: "https://itunes.apple.com/")!
                )
        }
        .scope(.singleton)
    }
    
    var localTrackService: Factory<LocalTrackService> {
        Factory(self) { @MainActor in
                .live(modelContainer: Self.shared.modelContainer())
        }
        .scope(.singleton)
    }
    
    var playback: Factory<PlaybackManager> {
        Factory(self) { @MainActor in
            PlaybackManager()
        }
        .scope(.singleton)
    }
    
    var modelContainer: Factory<ModelContainer> {
        Factory(self) {
            let schema = Schema([
                TrackModel.self
            ])
            
            let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            
            // TODO: Remove force unwrap here and add a better error handling
            return try! ModelContainer(for: schema, configurations: [modelConfiguration])
        }
        .scope(.singleton)
    }
}
