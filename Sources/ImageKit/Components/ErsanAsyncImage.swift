import SwiftUI
import DesignSystemKit
import HapticKit
import SkeletonUI
import GlassKit

#if canImport(UIKit)
import UIKit
#endif

/// A premium asynchronous image component for the ErsanQ ecosystem.
@MainActor
public struct ErsanAsyncImage: View {
    private let url: URL?
    private let contentMode: ContentMode
    private let showSkeleton: Bool
    private let useHaptics: Bool
    
    @StateObject private var loader: ErsanImageLoader
    @State private var hasLoaded = false
    
    public init(
        url: URL?,
        contentMode: ContentMode = .fill,
        showSkeleton: Bool = true,
        useHaptics: Bool = true
    ) {
        self.url = url
        self.contentMode = contentMode
        self.showSkeleton = showSkeleton
        self.useHaptics = useHaptics
        
        let initialLoader = ErsanImageLoader(url: url ?? URL(string: "about:blank")!)
        _loader = StateObject(wrappedValue: initialLoader)
    }
    
    public var body: some View {
        ZStack {
            if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
                    .onAppear {
                        if !hasLoaded && useHaptics {
                            #if os(iOS)
                            Haptic.play(.success)
                            #endif
                            hasLoaded = true
                        }
                    }
            } else if loader.isLoading {
                Rectangle()
                    .fill(Ersan.Color.glassWhite)
                    .skeleton(isLoading: showSkeleton)
            } else {
                ZStack {
                    Ersan.Gradient.surface
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundColor(Ersan.Color.glassStroke)
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: Ersan.Radius.card))
        .animation(.interactiveSpring(response: 0.4, dampingFraction: 0.7), value: loader.image)
        .task {
            if url != nil {
                await loader.load()
            }
        }
    }
}
