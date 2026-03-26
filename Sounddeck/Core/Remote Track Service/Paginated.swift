//
//  Paginated.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 24/03/26.
//

struct Paginated<T> {
    let currentPage: Int
    let totalPages: Int
    
    let data: [T]
}
