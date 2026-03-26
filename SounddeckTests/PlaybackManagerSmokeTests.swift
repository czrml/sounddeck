import Foundation
import Testing
@testable import Sounddeck

@MainActor
struct PlaybackManagerSmokeTests {
    @Test
    func playWithNoPreviewURLIsNoOp() {
        let manager = PlaybackManager()
        let noPreviewTrack = Track(
            id: 999,
            artist: .mockPrince,
            album: .mockPrince,
            title: "No Preview",
            duration: 120,
            artwork: nil,
            previewURL: nil
        )

        manager.play(noPreviewTrack)

        #expect(manager.currentTrack == nil)
        #expect(manager.currentTime == 0)
        #expect(manager.duration == 0)
    }

    @Test
    func seekClampsBetweenZeroAndDuration() {
        let manager = PlaybackManager()
        manager.play(.mockPrince)

        manager.seek(to: -10)
        #expect(manager.currentTime == 0)

        manager.seek(to: Track.mockPrince.duration + 50)
        #expect(manager.currentTime == Track.mockPrince.duration)
    }
}
