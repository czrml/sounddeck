//
//  Endpoints.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation

enum Endpoints {
    static func search(query: String, page: Int, limit: Int) -> Endpoint<SearchResponse> {
        Endpoint(
            path: "/search",
            method: .get,
            queryItems: [
                .init(name: "term", value: query.replacingOccurrences(of: " ", with: "+")),
                .init(name: "entity", value: "song"),
                .init(name: "page", value: "\(page)"),
                .init(name: "limit", value: "\(limit)"),
            ]
        )
    }
    
    static func tracks(for album: Album, page: Int, limit: Int) -> Endpoint<SearchResponse> {
        Endpoint(
            path: "/lookup",
            method: .get,
            queryItems: [
                .init(name: "id", value: "\(album.id)"),
                .init(name: "entity", value: "song"),
                .init(name: "page", value: "\(page)"),
                .init(name: "limit", value: "\(limit)"),
            ]
        )
    }
}
