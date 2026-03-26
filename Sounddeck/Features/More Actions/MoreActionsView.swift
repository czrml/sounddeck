//
//  MoreActionsView.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 26/03/26.
//

import SwiftUI

struct MoreActionsView: View {
    
    let track: Track
    
    let onShowAlbum: () -> Void
    
    var body: some View {
        NavigationStack {
            List {
                Button(action: onShowAlbum) {
                    Label("View album", systemImage: "music.note.square.stack")
                }
            }
            .listStyle(.inset)
            .tint(.primary)
            .scrollDisabled(true)
            .navigationBarTitleDisplayMode(.inline)
            .presentationDragIndicator(.visible)
            .navigationTitle(track.title)
            .navigationSubtitle(track.artist.name)
        }
        .presentationContentInteraction(.resizes)
        .presentationDetents([.fraction(0.2)])
    }
}

#Preview {
    MoreActionsView(track: .mockPrince) {
        
    }
}
