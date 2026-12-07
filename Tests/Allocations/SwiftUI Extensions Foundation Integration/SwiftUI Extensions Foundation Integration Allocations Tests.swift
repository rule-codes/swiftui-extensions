#if (os(macOS) || os(Linux)) && !DEBUG && canImport(SwiftUI)
    import Benchmark
    import SwiftUI
    import SwiftUI_Extensions_Foundation_Integration
    import Testing

    /// `markdown` parses its source with Foundation's AttributedString Markdown parser during the call. Those
    /// allocations are made inside Foundation, which the call exists to drive, so it is held to a round ceiling of
    /// 1,000 (203 measured on macOS 27.2).
    extension Allocations {
        @Test @MainActor
        func `Text.markdown(_:)`() {
            let source = "# Title\n\n1. One\n2. Two\n\nText."
            Self.record("Text.markdown(_:)", expected: 1_000) { Benchmark.consume(Text.markdown(source)) }
        }
    }
#endif
