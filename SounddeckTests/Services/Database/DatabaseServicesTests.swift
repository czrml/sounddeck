import Foundation
import SwiftData
import Testing
@testable import Sounddeck

struct DatabaseServicesTests {
    @Test
    func trackModelRoundTripPreservesDomainValues() async {
        let original = Track.mockDaftPunk
        let model = TrackModel(from: original)
        let mapped = model.asTrack
        
        #expect(mapped == original)
    }
    
    @MainActor
    @Test
    func localTrackServiceLiveSavesAndFetchesTracksFromInMemoryStore() async throws {
        let container = try makeInMemoryContainer()
        let service = LocalTrackService.live(modelContainer: container)
        
        try await service.save(.mockPrince)
        try await service.save(.mockDaftPunk)
        
        let tracks = try await service.tracks()
        
        #expect(tracks.count == 2)
        #expect(tracks.contains(.mockPrince))
        #expect(tracks.contains(.mockDaftPunk))
    }
    
    @MainActor
    private func makeInMemoryContainer() throws -> ModelContainer {
        let schema = Schema([TrackModel.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        return try ModelContainer(for: schema, configurations: [configuration])
    }
}
