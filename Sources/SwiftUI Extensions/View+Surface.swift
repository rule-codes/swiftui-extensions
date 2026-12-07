#if canImport(SwiftUI)
    public import SwiftUI

    extension View {
        /// Puts the view on the given glass, in the given shape.
        public func surface<S: Shape>(in shape: S, glass: Glass = .regular) -> some View {
            modifier(Surface(shape: shape, glass: glass))
        }
    }

    private struct Surface<S: Shape>: ViewModifier {
        let shape: S
        let glass: Glass
    }

    extension Surface {

        func body(content: Content) -> some View {
            content.glassEffect(glass, in: shape)
        }
    }

#endif
