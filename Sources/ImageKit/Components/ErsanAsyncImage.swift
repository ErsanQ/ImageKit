#if canImport(SwiftUI)
import SwiftUI
#if canImport(DesignSystemKit)
import DesignSystemKit
#endif
#if canImport(HapticKit)
import HapticKit
#endif
#if canImport(SkeletonUI)
import SkeletonUI
#endif
#if canImport(GlassKit)
import GlassKit
#endif

/// A premium, asynchronous image loading component designed for the ErsanQ ecosystem.
///
/// `ErsanAsyncImage` provides a high-end alternative to the standard `AsyncImage`,
/// featuring integrated skeleton loading, haptic feedback on success, 
/// and glassmorphic styling consistent with the rest of the ErsanQ kits.
///
/// ## Usage
/// ```swift
/// ErsanAsyncImage(url: URL(string: "https://example.com/image.jpg"))
///     .frame(width: 200, height: 200)
/// ```
@MainActor
public struct ErsanAsyncImage: View {
    private let url: URL?
    private let contentMode: ContentMode
    private let showSkeleton: Bool
    private let useHaptics: Bool
    
    @StateObject private var loader: ErsanImageLoader
    @State private var hasLoaded = false
    
    /// Creates a new ErsanAsyncImage instance.
    ///
    /// - Parameters:
    ///   - url: The remote URL of the image to load.
    ///   - contentMode: How the image should fit its container. Defaults to `.fill`.
    ///   - showSkeleton: If true, shows a shimmering placeholder while loading.
    ///   - useHaptics: If true, triggers a subtle success haptic when the image arrives.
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
            if let uiImage = loader.image {
                #if os(macOS)
                Image(nsImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
                #else
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
                    .onAppear {
                        if !hasLoaded && useHaptics {
                            #if os(iOS)
                            Haptic.shared.play(.notification(.success))
                            #endif
                            hasLoaded = true
                        }
                    }
                #endif
            } else if loader.isLoading {
                Rectangle()
                    #if canImport(DesignSystemKit)
                    .fill(Ersan.Color.glassWhite)
                    #else
                    .fill(Color.gray.opacity(0.1))
                    #endif
                    #if canImport(SkeletonUI)
                    .skeleton(active: showSkeleton)
                    #endif
            } else {
                ZStack {
                    #if canImport(DesignSystemKit)
                    Ersan.Gradient.surface
                    #else
                    Color.gray.opacity(0.2)
                    #endif
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        #if canImport(DesignSystemKit)
                        .foregroundColor(Ersan.Color.glassStroke)
                        #else
                        .foregroundColor(.gray)
                        #endif
                }
            }
        }
        #if canImport(DesignSystemKit)
        .clipShape(RoundedRectangle(cornerRadius: Ersan.Radius.card))
        #else
        .clipShape(RoundedRectangle(cornerRadius: 12))
        #endif
        .animation(.interactiveSpring(response: 0.4, dampingFraction: 0.7), value: hasLoaded)
        .onAppear {
            guard url != nil else { return }
            Task { await loader.load() }
        }
    }
}
#endif
