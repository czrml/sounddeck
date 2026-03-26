import Foundation
import Testing
@testable import Sounddeck

struct RemoteTrackServiceTests {
    
    @Test("Remote Track Service Executes Injected Closures With Input Values")
    func remoteTrackServiceExecutesInjectedClosuresWithInputValues() async throws {
        let service = RemoteTrackService(
            searchTracks: { query, page, limit in
                #expect(query == "purple rain")
                #expect(page == 2)
                #expect(limit == 20)
                
                return Paginated(currentPage: page, totalPages: 3, data: [.mockPrince])
            },
            fetchTracksOfAlbum: { album, page, limit in
                #expect(album == .mockDaftPunk)
                #expect(page == 4)
                #expect(limit == 10)
                
                return Paginated(currentPage: page, totalPages: 2, data: [.mockDaftPunk])
            }
        )
        
        let searchResult = try await service.searchTracks("purple rain", 2, 20)
        let albumResult = try await service.fetchTracksOfAlbum(.mockDaftPunk, 4, 10)
        
        #expect(searchResult.currentPage == 2)
        #expect(searchResult.totalPages == 3)
        #expect(searchResult.data == [.mockPrince])
        
        #expect(albumResult.currentPage == 4)
        #expect(albumResult.totalPages == 2)
        #expect(albumResult.data == [.mockDaftPunk])
    }
    
    @Test("Remote Track Service Mock Returns Expected Pagination And Data")
    func remoteTrackServiceMockReturnsExpectedPaginationAndData() async throws {
        let search = try await RemoteTrackService.mock.searchTracks("anything", 3, 15)
        let albumTracks = try await RemoteTrackService.mock.fetchTracksOfAlbum(.mockDaftPunk, 1, 50)
        
        #expect(search.currentPage == 3)
        #expect(search.totalPages == 1)
        #expect(search.data.count == 5)
        #expect(search.data.contains(.mockBeatles))
        
        #expect(albumTracks.currentPage == 1)
        #expect(albumTracks.totalPages == 1)
        #expect(albumTracks.data == [.mockDaftPunk, .mockDaftPunk2, .mockDaftPunk3])
    }
}
