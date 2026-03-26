//
//  EmptySearchState.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import SwiftUI

struct EmptySearchState: View {
    var body: some View {
        ContentUnavailableView(
            "Your search results will appear here",
            systemImage: "magnifyingglass",
            description: Text("Search a song to get started.")
        )
    }
}

#Preview {
    EmptySearchState()
}
