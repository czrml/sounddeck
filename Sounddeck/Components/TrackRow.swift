//
//  TrackRow.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import SwiftUI

struct TrackRow<ActionContent: View>: View {
        
    let track: Track
    
    var compactSize = false
    
    let action: () -> Void
    
    @ViewBuilder
    let actionContent: () -> ActionContent
    
    var body: some View {
        Button(action: action) {
            HStack {
                ArtworkImage(
                    size: compactSize ? .compact : .default,
                    url: track.artwork
                )
                
                VStack(alignment: .leading) {
                    Text(track.title)
                        .lineLimit(Layout.titleLineLimit)
                        .font(compactSize ? .footnote : .default)
                    Text(track.artist.name)
                        .lineLimit(Layout.artistLineLimit)
                        .font(compactSize ? .caption2 : .subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                actionContent()
                    .labelStyle(.iconOnly)
            }
            .contentShape(.rect)
        }
        .tint(.primary)
        .listRowSeparator(.hidden)
    }
}

extension TrackRow {
    enum Layout {
        static var titleLineLimit: Int { 1 }
        static var artistLineLimit: Int { 1 }
    }
}

extension TrackRow where ActionContent == EmptyView {
    init (
        track: Track,
        compactSize: Bool = false,
        action: @escaping () -> Void
    ) {
        self.init(
            track: track,
            compactSize: compactSize,
            action: action
        ) {
            EmptyView()
        }
    }
}

#Preview {
    VStack {
        TrackRow(track: .mockPrince) {
            /* noop */
        } actionContent: {
            Button("More", systemImage: "ellipsis") { /* noop */ }
        }
        
        TrackRow(track: .mockRHCP) {
            /* noop */
        }
        
        TrackRow(track: .mockBeatles) {
            /* noop */
        } actionContent: {
            Button("More", systemImage: "ellipsis") { /* noop */ }
        }
        
        TrackRow(track: .mockMadonna, compactSize: true) {
            /* noop */
        } actionContent: {
            Button("More", systemImage: "ellipsis") { /* noop */ }
        }
        
        TrackRow(track: .mockDaftPunk) {
            /* noop */
        } actionContent: {
            Button("More", systemImage: "ellipsis") { /* noop */ }
        }
    }
    .padding()
}
