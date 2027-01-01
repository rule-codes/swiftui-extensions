#if canImport(SwiftUI)
    import CoreTransferable
    import Foundation
    import Standard_Library_Extensions_Test_Support
    import SwiftUI
    import SwiftUI_Extensions
    import Testing
    import UniformTypeIdentifiers

    enum `Emblem Tests` {}

    extension `Emblem Tests` {
        @Suite struct `An emblem` {
            @Test(.hang) func `exports its symbol as a PNG image`() async throws {
                let png = try await Image(emblem: "building.2").exported(as: .png)
                #expect(png.starts(with: [0x89, 0x50, 0x4E, 0x47]))
                #expect(png.dropFirst(16).prefix(4).reduce(0) { $0 << 8 | Int($1) } == 360)
            }
        }
    }

#endif
