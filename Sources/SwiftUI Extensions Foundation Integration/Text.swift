#if canImport(SwiftUI)
    import Foundation
    public import SwiftUI
    import SwiftUI_Extensions

    extension Text {
        /// Read-only Markdown: headers as titles, list items numbered, every other block as text, all selectable.
        @MainActor
        public static func markdown(_ source: String) -> some View {
            let document: AttributedString
            do {
                document = try AttributedString(markdown: source, options: .init(interpretedSyntax: .full))
            } catch {
                document = AttributedString(source)
            }
            let blocks = document.runs[\.presentationIntent].map { intent, range in
                (kinds: intent?.components.map(\.kind) ?? [], text: AttributedString(document[range]))
            }
            return VStack(alignment: .leading, spacing: 14) {
                ForEach(blocks.indices, id: \.self) { index in
                    let kinds = blocks[index].kinds
                    let text = blocks[index].text
                    switch (kinds.lazy.compactMap(\.header).first, kinds.lazy.compactMap(\.ordinal).first) {
                    case (let level?, _): Text(text).font(level == 1 ? .title.bold() : .title2.bold()).padding(.top, level == 1 ? 0 : 10)

                    case (_, let ordinal?): Text(text).numbered("\(ordinal)")

                    case (nil, nil): Text(text)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .textSelection(.enabled)
        }
    }

#endif
