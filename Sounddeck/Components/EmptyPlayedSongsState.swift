//
//  EmptyPlayedSongsState.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import SwiftUI

struct EmptyPlayedSongsState: View {
    
    let action: () -> Void
    
    var body: some View {
        ContentUnavailableView {
            Label("No played songs found", systemImage: "music.pages")
        } description: {
            Text("Your played songs will appear here. Search a song to get started")
        } actions: {
            Button("Search", action: action)
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    EmptyPlayedSongsState {
        /* noop */
    }
}
