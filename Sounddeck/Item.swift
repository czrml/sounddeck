//
//  Item.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 22/03/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
