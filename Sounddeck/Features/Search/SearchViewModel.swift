//
//  SearchViewModel.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 25/03/26.
//

import FactoryKit
import Observation

@Observable
final class SearchViewModel {
    @ObservationIgnored @Injected(\.remoteTrackService) var remoteTrackService: RemoteTrackService
    
    let searchQuery: String
    let onTrackSelection: (Track) -> Void
    
    var page: Int = 0
    var pageSize: Int = 50
    
    var hasMore: Bool = true
    
    private(set) var tracks: [Track] = []
    private(set) var isLoading: Bool = false
    private(set) var showError: Bool = false
    
    var showEmptyState: Bool {
        tracks.isEmpty && !isLoading && !showError
    }
    
    init(
        query: String,
        onTrackSelection: @escaping (Track) -> Void
    ) {
        self.searchQuery = query
        self.onTrackSelection = onTrackSelection
    }
    
    func onAppear() {
        fetchTracks()
    }
    
    func onTrackAppear(_ track: Track) {
        if track == tracks.last {
            fetchNextPage()
        }
    }
    
    func onTrackSelection(_ track: Track) {
        self.onTrackSelection(track)
    }
    
    func fetchTracks() {
        Task {
            isLoading = true
            do {
                let paginated = try await remoteTrackService.searchTracks(searchQuery, page, pageSize)
                try? await Task.sleep(for: .seconds(1))
                let tracks = paginated.data
                self.hasMore = !tracks.isEmpty
                self.tracks.append(contentsOf: paginated.data)
            } catch {
                self.showError = true
            }
            isLoading = false
        }
    }
    
    func fetchNextPage() {
        guard hasMore, !isLoading else { return }
        
        page += 1
        fetchTracks()
    }
}
