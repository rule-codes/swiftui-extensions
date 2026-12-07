#if canImport(SwiftUI)
    public import SwiftUI

    extension View {
        /// Puts the ordinal, followed by a period, before the view on its first text baseline.
        public func numbered(_ ordinal: String) -> some View {
            modifier(Numbered(ordinal: ordinal))
        }
    }

    private struct Numbered: ViewModifier {
        let ordinal: String
    }

    extension Numbered {

        func body(content: Content) -> some View {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(verbatim: "\(ordinal).").monospacedDigit().foregroundStyle(.secondary)
                content
            }
        }
    }

#endif
