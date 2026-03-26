//
//  ArtworkImage.swift
//  Sounddeck
//
//  Created by Cezar Mauricio on 23/03/26.
//

import SwiftUI

struct ArtworkImage: View {
    
    var size: Size = .default
    let url: URL?
    
    var resizedURL: URL? {
        url?.deletingLastPathComponent().appendingPathComponent(size.imageURLIdentifier)
    }
    
    var body: some View {
        Group {
            if size == .fill {
                image
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                image
                    .frame(width: size.width, height: size.height)
            }
        }
        .background(.quinary)
        .clipShape(.rect(cornerRadius: size.cornerRadius))
    }
    
    @ViewBuilder
    var image: some View {
        if let resizedURL {
            AsyncImage(url: resizedURL) { phase in
                Group {
                    switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .transition(.opacity)
                        case .failure:
                            Image(systemName: Layout.errorFallbackIcon)
                                .resizable()
                                .scaledToFit()
                                .frame(width: size.width * Layout.imageSizeMultiplier)
                                .foregroundStyle(.tertiary)
                        default:
                            ProgressView()
                    }
                }
                .animation(.easeInOut, value: phase.image)
            }
        } else {
            Image(systemName: Layout.noImageFallbackIcon)
                .resizable()
                .scaledToFit()
                .frame(width: size.width * Layout.imageSizeMultiplier)
                .foregroundStyle(.tertiary)
        }
    }
}

extension ArtworkImage {
    enum Layout {
        static let compactSize: CGFloat = 32
        static let size: CGFloat = 52
        static let mediumSize: CGFloat = 120
        static let featuredSize: CGFloat = 264
        
        static let compactCornerRadius: CGFloat = 4
        static let cornerRadius: CGFloat = 8
        static let mediumCornerRadius: CGFloat = 16
        static let featuredCornerRadius: CGFloat = 32
        
        static let imageSizeMultiplier: CGFloat = 0.4
        
        static let noImageFallbackIcon = "music.quarternote.3"
        static let errorFallbackIcon = "photo.badge.exclamationmark"
    }
    
    enum Size {
        case compact
        case `default`
        case medium
        case expanded
        case fill
        
        var width: CGFloat {
            switch self {
                case .compact: return Layout.compactSize
                case .medium: return Layout.mediumSize
                case .expanded: return Layout.featuredSize
                default: return Layout.size
            }
        }
        
        var height: CGFloat {
            switch self {
                case .compact: return Layout.compactSize
                case .medium: return Layout.mediumSize
                case .expanded: return Layout.featuredSize
                default: return Layout.size
            }
        }
        
        var cornerRadius: CGFloat {
            switch self {
                case .compact: return Layout.compactCornerRadius
                case .default: return Layout.cornerRadius
                case .medium: return Layout.mediumCornerRadius
                case .expanded: return Layout.featuredCornerRadius
                case .fill: return .zero
            }
        }
        
        var imageURLIdentifier: String {
            let size = self == .fill ? Size.expanded : self
            
            let width = Int(size.width)
            let height = Int(size.height)
            
            return "\(width)x\(height)bb.jpg"
        }
    }
}

#Preview {
    VStack {
        ArtworkImage(size: .compact, url: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/c1/b6/79/c1b679f5-d59d-1b3e-62ab-514de20f06c6/093624912002.jpg/30x30bb.jpg"))
        ArtworkImage(url: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/c1/b6/79/c1b679f5-d59d-1b3e-62ab-514de20f06c6/093624912002.jpg/30x30bb.jpg"))
        ArtworkImage(size: .expanded, url: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/c1/b6/79/c1b679f5-d59d-1b3e-62ab-514de20f06c6/093624912002.jpg/30x30bb.jpg"))
        ArtworkImage(url: .init(string: "should-fail"))
        ArtworkImage(url: nil)
    }
    .padding()
    .background {
        ArtworkImage(size: .fill, url: .init(string: "https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/c1/b6/79/c1b679f5-d59d-1b3e-62ab-514de20f06c6/093624912002.jpg/30x30bb.jpg"))
            .opacity(0.2)
    }
}
