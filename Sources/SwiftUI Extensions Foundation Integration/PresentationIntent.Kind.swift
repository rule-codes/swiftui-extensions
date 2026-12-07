#if canImport(SwiftUI)
    import Foundation

    extension PresentationIntent.Kind {
        var header: Int? { if case .header(let level) = self { level } else { nil } }
        var ordinal: Int? { if case .listItem(let ordinal) = self { ordinal } else { nil } }
    }

#endif
