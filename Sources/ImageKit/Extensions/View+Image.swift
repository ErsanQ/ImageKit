#if canImport(SwiftUI)
import SwiftUI
import DesignSystemKit
import GlassKit

/// Premium image styles for the ErsanQ ecosystem.
public enum ErsanImageStyle {
    case glassy
    case vibrant
    case monochrome
    case none
}

public struct ErsanImageModifier: ViewModifier {
    let style: ErsanImageStyle
    
    public func body(content: Content) -> some View {
        switch style {
        case .glassy:
            content
                .blur(radius: 5)
                .overlay(
                    RoundedRectangle(cornerRadius: Ersan.Radius.card)
                        .stroke(Ersan.Color.glassStroke.opacity(0.3), lineWidth: 1)
                )
        case .vibrant:
            content
                .saturation(1.5)
                .contrast(1.2)
        case .monochrome:
            content
                .grayscale(1.0)
                .contrast(1.1)
        case .none:
            content
        }
    }
}

public extension View {
    /// Apply an ErsanQ premium image style to the view.
    func ersanImageStyle(_ style: ErsanImageStyle) -> some View {
        self.modifier(ErsanImageModifier(style: style))
    }
}
#endif
