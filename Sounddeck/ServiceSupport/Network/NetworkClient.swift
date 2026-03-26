//
//  NetworkClient.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import Foundation

protocol NetworkRequesting: Sendable {
    func request<Response: Decodable>(
        endpoint: Endpoint<Response>,
        on baseURL: URL
    ) async throws -> Response
}

struct NetworkClient: NetworkRequesting {
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.session = session
        self.decoder = decoder
    }
    
    func request<Response: Decodable>(
        endpoint: Endpoint<Response>,
        on baseURL: URL
    ) async throws -> Response {
        var components = URLComponents(url: baseURL.appending(path: endpoint.path), resolvingAgainstBaseURL: false)
        
        components?.queryItems = endpoint.queryItems
        
        guard let url = components?.url else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        
        let (data, _) = try await session.data(for: request)
        
        return try decoder.decode(Response.self, from: data)
    }
}
