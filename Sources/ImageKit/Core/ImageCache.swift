#if canImport(SwiftUI)
import Foundation
import SwiftUI
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// A high-performance singleton for image caching in the ErsanQ ecosystem.
public final class ErsanImageCache {
    public static let shared = ErsanImageCache()
    
    private let cache = NSCache<NSURL, PlatformImage>()
    
    private init() {
        // Limit cache to 100MB roughly (100 images @ 1MB)
        cache.countLimit = 100
        cache.totalCostLimit = 1024 * 1024 * 100
    }
    
    /// Retrieve an image from the cache.
    public func image(for url: URL) -> PlatformImage? {
        return cache.object(forKey: url as NSURL)
    }
    
    /// Insert an image into the cache.
    public func insert(_ image: PlatformImage, for url: URL) {
        cache.setObject(image, forKey: url as NSURL)
    }
    
    /// Clear all images from the cache.
    public func clear() {
        cache.removeAllObjects()
    }
}
#endif
