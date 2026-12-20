#if canImport(SwiftUI)
    public import SwiftUI

    extension EnvironmentValues {
        @Entry public var division: CGRect?
    }

    extension View {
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
