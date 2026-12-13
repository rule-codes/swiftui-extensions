#if (os(macOS) || os(Linux)) && !DEBUG && canImport(SwiftUI)
    import Benchmark
    import SwiftUI
    import SwiftUI_Extensions_Core_Graphics
    import Testing

    extension Allocations {
        @Test @MainActor
        func `Sequence.pdf(page:margin:spacing:block:)`() {
            let lines = ["One", "Two"]
            // CEILING: SwiftUI's ImageRenderer and a Core Graphics PDF context allocate inside the call it drives; a round 10,000.
            Self.record("Sequence.pdf(page:margin:spacing:block:)", expected: 10_000) {
                Benchmark.consume(lines.pdf { Text(verbatim: $0) })
            }
        }
    }
#endif
