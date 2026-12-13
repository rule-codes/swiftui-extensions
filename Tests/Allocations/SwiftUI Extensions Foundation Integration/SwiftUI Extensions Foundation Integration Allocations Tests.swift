#if (os(macOS) || os(Linux)) && !DEBUG && canImport(SwiftUI)
    import Benchmark
    import SwiftUI
    import SwiftUI_Extensions_Foundation_Integration
    import Testing

    extension Allocations {
        @Test @MainActor
        func `Text.markdown(_:)`() {
            let source = "# Title\n\n1. One\n2. Two\n\nText."
            // CEILING: Foundation's Markdown parser allocates inside the call it drives; a round 1,000 (203 measured on macOS 27.2).
            Self.record("Text.markdown(_:)", expected: 1_000) { Benchmark.consume(Text.markdown(source)) }
        }
    }
#endif
