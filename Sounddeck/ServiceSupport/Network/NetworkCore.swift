//
//  NetworkCore.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

struct Endpoint<Response: Decodable>: Hashable, Sendable {
    let path: String
    let method: HTTPMethod
    let queryItems: [URLQueryItem]
    
    // TODO: Add other parameters when required
    
    init(
        path: String,
        method: HTTPMethod,
        queryItems: [URLQueryItem] = []
    ) {
        self.path = path
        self.method = method
        self.queryItems = queryItems
    }
}

enum HTTPMethod: String, Sendable {
    case get = "GET"
    // TODO: Add other verbs when required
}
