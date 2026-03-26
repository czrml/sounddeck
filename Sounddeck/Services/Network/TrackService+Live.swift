//
//  RemoteTrackService+Live.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation

extension RemoteTrackService {
    static func live(
        client: some NetworkRequesting,
        baseURL: URL
    ) -> RemoteTrackService {
        RemoteTrackService(
            searchTracks: { @MainActor query, page, limit in
                let endpoint = Endpoints.search(query: query, page: page, limit: limit)
                let response = try await client.request(endpoint: endpoint, on: baseURL)
                
                return .init(
                    currentPage: page,
                    totalPages: response.resultCount / limit,
                    data: response.results.map(\.asTrack)
                )
            },
            fetchTracksOfAlbum: { @MainActor album, page, limit in
                let endpoint = Endpoints.tracks(for: album, page: page, limit: limit)
                let response = try await client.request(endpoint: endpoint, on: baseURL)
                
                return .init(
                    currentPage: page,
                    totalPages: response.resultCount / limit,
                    data: response.results.map(\.asTrack)
                )
            }
        )
    }
}
