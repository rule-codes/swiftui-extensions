#if canImport(SwiftUI)
    public import SwiftUI

    extension Image {
        /// An emblem: the white symbol on a rounded square of the tint, rendered at three times its point size.
        @MainActor
        public init(emblem systemName: String, tint: Color = .accentColor, size: CGFloat = 120) {
            let renderer = ImageRenderer(
                content: Image(systemName: systemName)
                    .font(.system(size: size * 0.53))
                    .foregroundStyle(.white)
                    .frame(width: size, height: size)
                    .background(tint, in: .rect(cornerRadius: size * 0.22))
            )
            renderer.scale = 3
            self = renderer.cgImage.map { Image(decorative: $0, scale: 3) } ?? Image(systemName: systemName)
        }
    }

#endif
