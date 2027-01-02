#if canImport(SwiftUI)
    import Byte
    import SwiftUI_Extensions
    import SwiftUI_Extensions_Core_Graphics
    import Foundation
    import SwiftUI
    import Testing
    import PDFKit

    enum `Boundary Tests` {}

    extension `Boundary Tests` {
        @Suite struct `Accessory division boundaries` {
            @Test func `a square frame divides vertically`() {
                #expect(
                    CGRect(x: 0, y: 0, width: 400, height: 400).division(width: 40)
                        == CGRect(x: 180, y: 0, width: 40, height: 400)
                )
            }

            @Test func `the division follows an offset frame`() {
                #expect(
                    CGRect(x: 100, y: 50, width: 800, height: 400).division(width: 40)
                        == CGRect(x: 480, y: 50, width: 40, height: 400)
                )
            }

            @Test func `a zero width division is a line through the center`() {
                #expect(
                    CGRect(x: 0, y: 0, width: 400, height: 800).division(width: 0)
                        == CGRect(x: 0, y: 400, width: 400, height: 0)
                )
            }
        }
    }

    extension `Boundary Tests` {
        @Suite struct `Paged PDF boundaries` {
            @Test func `no blocks render one blank page`() throws {
                let document = try #require(PDFDocument(data: Data([String]().pdf { Text(verbatim: $0) }.map(\.bitPattern))))
                #expect(document.pageCount == 1)
            }

            @Test func `one block renders one page`() throws {
                let document = try #require(PDFDocument(data: Data(["Memo"].pdf { Text(verbatim: $0) }.map(\.bitPattern))))
                #expect(document.pageCount == 1)
            }

            @Test func `a block taller than the page gets a page of its own`() throws {
                let document = try #require(PDFDocument(data: Data([10, 2000, 10].pdf { Color.clear.frame(height: CGFloat($0)) }.map(\.bitPattern))))
                #expect(document.pageCount == 3)
            }
        }
    }

#endif
