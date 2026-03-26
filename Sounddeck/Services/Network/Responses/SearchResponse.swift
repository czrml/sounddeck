//
//  SearchResponse.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

import Foundation

struct SearchResponse: Decodable, Hashable, Sendable {
    let resultCount: Int
    let results: [SearchResultResponse]
}

extension SearchResponse {
    enum CodingKeys: String, CodingKey {
        case resultCount
        case results
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        resultCount = try container.decode(Int.self, forKey: .resultCount)
        
        var resultsContainer = try container.nestedUnkeyedContainer(forKey: .results)
        var results = [SearchResultResponse]()
        
        while !resultsContainer.isAtEnd {
            guard let result = try? resultsContainer.decode(SearchResultResponse.self) else {
                _ = try? resultsContainer.decode(DummyCodable.self)
                
                continue
            }
            
            results.append(result)
        }
        
        self.results = results
    }
}

// Used to filter Album type search results when doing a lookup operation
private struct DummyCodable: Codable { /* noop */ }
