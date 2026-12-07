#if canImport(SwiftUI)
    /// Collects the bytes a PDF context writes.
    final class Sink {
        var bytes: [UInt8] = []
    }

#endif
