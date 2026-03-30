import SwiftUI
import ImageKit
import DesignSystemKit

struct ImageExampleView: View {
    let images = [
        "https://picsum.photos/id/10/800/600",
        "https://picsum.photos/id/20/800/600",
        "https://picsum.photos/id/30/800/600",
        "https://picsum.photos/id/40/800/600",
        "https://picsum.photos/id/50/800/600"
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    Text("ImageKit Gallery")
                        .font(.largeTitle)
                        .fontWeight(.black)
                        .padding(.top)
                    
                    ForEach(images, id: \.self) { urlString in
                        ErsanCard {
                            VStack(alignment: .leading) {
                                ErsanAsyncImage(
                                    url: URL(string: urlString),
                                    contentMode: .fill
                                )
                                .frame(height: 200)
                                .cornerRadius(12)
                                
                                Text("High Resolution Image")
                                    .font(.headline)
                                    .padding(.horizontal)
                                    .padding(.top, 8)
                                    .foregroundColor(.white)
                                
                                Text("Loaded asynchronously with native caching and shimmer effects.")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .padding(.horizontal)
                                    .padding(.bottom, 12)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .background(Ersan.Color.secondary.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ImageExampleView()
}
