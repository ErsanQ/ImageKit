#if canImport(SwiftUI)
import SwiftUI

public extension View {
    /// Loads and displays an asynchronous image with premium effects.
    /// - Parameters:
    ///   - url: The remote URL of the image.
    ///   - contentMode: How the image should fit its container.
    ///   - showSkeleton: Whether to show a shimmering skeleton during load.
    ///   - useHaptics: Whether to trigger success haptics on load.
    /// - Returns: A view containing the asynchronous image.
    func ersanImage(
        url: URL?,
        contentMode: ContentMode = .fill,
        showSkeleton: Bool = true,
        useHaptics: Bool = true
    ) -> some View {
        ErsanAsyncImage(
            url: url,
            contentMode: contentMode,
            showSkeleton: showSkeleton,
            useHaptics: useHaptics
        )
    }
}
#endif
