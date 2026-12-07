#if (os(macOS) || os(Linux)) && !DEBUG && canImport(SwiftUI)
    import Benchmark
    import SwiftUI
    import SwiftUI_Extensions_Core_Graphics
    import Testing

    /// `pdf` renders each block once with SwiftUI's ImageRenderer into a Core Graphics PDF context. Those
    /// allocations are made inside SwiftUI and Core Graphics, which the call exists to drive, so it is held to a
    /// round ceiling of 10,000.
    extension Allocations {
        @Test @MainActor
        func `Sequence.pdf(page:margin:spacing:block:)`() {
            let lines = ["One", "Two"]
            Self.record("Sequence.pdf(page:margin:spacing:block:)", expected: 10_000) {
                Benchmark.consume(lines.pdf { Text(verbatim: $0) })
            }
        }
    }
#endif
