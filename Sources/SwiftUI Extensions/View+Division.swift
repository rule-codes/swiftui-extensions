#if canImport(SwiftUI)
    public import SwiftUI

    extension EnvironmentValues {
        /// The band of the window, in global coordinates, that content keeps clear of, such as a display fold.
        @Entry public var division: CGRect?
    }

    extension View {
        /// Provides a simulated division of the given width for the frame this is applied to, or no division when
        /// the width is nil. The default simulates one of 40 points when the app was launched with `-folded`.
        public func division(simulated width: CGFloat? = CommandLine.arguments.contains("-folded") ? 40 : nil) -> some View {
            modifier(Observing(width: width))
        }

        public func division(_ division: CGRect?) -> some View {
            environment(\.division, division)
        }
    }

    private struct Observing: ViewModifier {
        var width: CGFloat?
        @State private var division: CGRect?
    }

    extension Observing {

        func body(content: Content) -> some View {
            content
                .onGeometryChange(for: CGRect.self) {
                    $0.frame(in: .global)
                } action: { frame in
                    division = width.map { frame.division(width: $0) }
                }
                .environment(\.division, division)
        }
    }

#endif
