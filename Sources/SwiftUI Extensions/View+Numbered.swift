#if canImport(SwiftUI)
    public import SwiftUI

    extension View {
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
