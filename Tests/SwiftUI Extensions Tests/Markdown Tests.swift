#if canImport(SwiftUI)
    import SwiftUI
    import SwiftUI_Extensions_Foundation_Integration
    import Testing

    enum `Markdown Tests` {}

    extension `Markdown Tests` {
        @Suite struct `Markdown text` {
            @Test func `renders headers, list items and paragraphs`() throws {
                let image = try #require(
                    ImageRenderer(content: Text.markdown("# Title\n\n1. First\n2. Second\n\nBody").frame(width: 300)).cgImage
                )
                #expect(image.height > 0)
            }
        }
    }

#endif
