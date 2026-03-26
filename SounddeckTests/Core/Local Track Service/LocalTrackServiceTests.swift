import Foundation
import Testing
@testable import Sounddeck

struct LocalTrackServiceTests {

    @Test("Local Track Service Executes Injected Closures")
    func localTrackServiceExecutesInjectedClosures() async throws {
        let expectedTrack = Track.mockBeatles
        var savedTrack: Track?
        
        let service = LocalTrackService(
            tracks: { [expectedTrack] },
            save: { @MainActor track in
                savedTrack = .mockPrince
            }
        )
        
        let tracks = try await service.tracks()
        try await service.save(.mockPrince)
        
        #expect(tracks == [expectedTrack])
        #expect(savedTrack == .mockPrince)
    }
}
