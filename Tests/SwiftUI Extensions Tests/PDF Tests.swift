#if canImport(SwiftUI)
    import Byte
    import SwiftUI_Extensions
    import SwiftUI_Extensions_Core_Graphics
    import Foundation
    import SwiftUI
    import Testing
    import PDFKit

    enum `PDF Tests` {}

    extension `PDF Tests` {
        @Suite struct `Paged PDF` {
            @Test func `renders blocks as a PDF document`() {
                #expect(["Memo"].pdf { Text(verbatim: $0) }.starts(with: [Byte](utf8: "%PDF")))
            }

            @Test func `flows blocks onto A4 pages, never splitting a block`() throws {
                let document = try #require(PDFDocument(data: Data((1...60).pdf { Text(verbatim: "Paragraph \($0)").font(.title) }.map(\.bitPattern))))
                #expect(document.pageCount > 1)
                #expect(try #require(document.page(at: 0)).bounds(for: .mediaBox).size == .a4)
                #expect((0..<document.pageCount).compactMap { document.page(at: $0)?.string }.joined(separator: "\n").components(separatedBy: "Paragraph ").count == 61)
            }
        }
    }

#endif
