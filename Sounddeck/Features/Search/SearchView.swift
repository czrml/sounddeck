//
//  SearchResultsView.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 25/03/26.
//

import SwiftUI
import FactoryKit

struct SearchView: View {
    
    @State var viewModel: SearchViewModel
    
    init(for query: String, onTrackSelection: @escaping (Track) -> Void) {
        self.viewModel = .init(query: query, onTrackSelection: onTrackSelection)
    }
    
    var body: some View {
        List {
            ForEach(viewModel.tracks) { track in
                TrackRow(track: track, action: { viewModel.onTrackSelection(track) })
                    .onAppear { viewModel.onTrackAppear(track) }
            }
            
            if viewModel.isLoading {
                ProgressView()
                    .id(UUID())
                    .frame(maxWidth: .infinity, alignment: .center)
                    .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
        .task(viewModel.onAppear)
        .overlay {
            if viewModel.showError {
                ContentUnavailableView(
                    "An error occurred while searching for songs",
                    systemImage: "exclamationmark.triangle",
                    description: Text("Please try again later.")
                )
            }
        }
    }
}

#Preview {
    let _ = Container.shared.remoteTrackService.register { @MainActor in .mock }
    
    SearchView(for: "abc") { track in
        
    }
}
