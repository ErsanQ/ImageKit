#if canImport(SwiftUI)
import Foundation
import SwiftUI
import Combine
#if canImport(UIKit)
import UIKit
public typealias PlatformImage = UIImage
#elseif canImport(AppKit)
import AppKit
public typealias PlatformImage = NSImage
#endif

/// An actor-isolated image loader that handles network requests and caching.
@MainActor
public class ErsanImageLoader: ObservableObject {
    @Published public var image: PlatformImage?
    @Published public var isLoading = false
    @Published public var error: Error?
    
    private let url: URL
    private let cache = ErsanImageCache.shared
    
    public init(url: URL) {
        self.url = url
    }
    
    /// Load the image from the cache or network.
    public func load() async {
        // 1. Check cache
        if let cachedImage = cache.image(for: url) {
            self.image = cachedImage
            return
        }
        
        // 2. Network Load
        isLoading = true
        defer { isLoading = false }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            guard let downloadedImage = PlatformImage(data: data) else {
                throw URLError(.badServerResponse)
            }
            
            // 3. Cache and update
            cache.insert(downloadedImage, for: url)
            self.image = downloadedImage
        } catch {
            self.error = error
        }
    }
}
#endif
