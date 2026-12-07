#if (os(macOS) || os(Linux)) && !DEBUG && canImport(SwiftUI)
    import Benchmark
    import SwiftUI
    import SwiftUI_Extensions
    import Testing

    /// A call that returns a view only builds a value of nested structs; SwiftUI allocates when it renders the
    /// value, which is not part of the call, so each such call is held to 0. `Image(emblem:)` renders the emblem
    /// with SwiftUI's ImageRenderer during the call: those allocations are made inside SwiftUI, which the call
    /// exists to drive, so it is held to a round ceiling of 1,000 (194 measured on macOS 27.2).
    extension Allocations {
        @Test @MainActor
        func `CGRect.division(width:)`() {
            let frame = CGRect(x: 0, y: 0, width: 800, height: 600)
            Self.record("CGRect.division(width:)", expected: 0) { Benchmark.consume(frame.division(width: 40)) }
        }

        @Test @MainActor
        func `Text.filter(isOn:options:)`() {
            let title = Text(verbatim: "Filter")
            let isOn = Binding.constant(true)
            Self.record("Text.filter(isOn:options:)", expected: 0) {
                Benchmark.consume(title.filter(isOn: isOn) { EmptyView() })
            }
        }

        @Test @MainActor
        func `Text.filter(summary:action:)`() {
            let title = Text(verbatim: "Filter")
            let summary = Text(verbatim: "All")
            Self.record("Text.filter(summary:action:)", expected: 0) {
                Benchmark.consume(title.filter(summary: summary) {})
            }
        }

        @Test @MainActor
        func `View.detents(resting:otherwise:expanded:)`() {
            let view = EmptyView()
            Self.record("View.detents(resting:otherwise:expanded:)", expected: 0) {
                Benchmark.consume(view.detents(resting: 200, otherwise: .medium, expanded: .large))
            }
        }

        @Test @MainActor
        func `View.displaced(toward:)`() {
            let view = EmptyView()
            Self.record("View.displaced(toward:)", expected: 0) { Benchmark.consume(view.displaced(toward: .trailing)) }
        }

        @Test @MainActor
        func `View.division(simulated:)`() {
            let view = EmptyView()
            Self.record("View.division(simulated:)", expected: 0) { Benchmark.consume(view.division()) }
        }

        @Test @MainActor
        func `View.division(_:)`() {
            let view = EmptyView()
            let band = CGRect(x: 380, y: 0, width: 40, height: 600)
            Self.record("View.division(_:)", expected: 0) { Benchmark.consume(view.division(band)) }
        }

        @Test @MainActor
        func `View.numbered(_:)`() {
            let view = EmptyView()
            let ordinal = "1"
            Self.record("View.numbered(_:)", expected: 0) { Benchmark.consume(view.numbered(ordinal)) }
        }

        @Test @MainActor
        func `View.surface(in:glass:)`() {
            let view = EmptyView()
            Self.record("View.surface(in:glass:)", expected: 0) {
                Benchmark.consume(view.surface(in: .rect(cornerRadius: 12), glass: .regular))
            }
        }

        @Test @MainActor
        func `Image.init(emblem:tint:size:)`() {
            Self.record("Image.init(emblem:tint:size:)", expected: 1_000) {
                Benchmark.consume(Image(emblem: "star", tint: .blue, size: 120))
            }
        }
    }
#endif
