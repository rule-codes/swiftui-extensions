#if canImport(SwiftUI)
    import CoreGraphics
    public import SwiftUI
    public import SwiftUI_Extensions

    extension Sequence {
        /// The bytes of a PDF document whose pages hold the elements' blocks in order, none split across pages.
        @MainActor
        public func pdf<Block: View>(
            page: CGSize = .a4,
            margin: CGFloat = 56,
            spacing: CGFloat = 12,
            @ViewBuilder block: @escaping (Element) -> Block
        ) -> [UInt8] {
            let elements = Array(self)
            let width = page.width - 2 * margin
            let height = page.height - 2 * margin
            let heights = elements.map { element in
                var measured = CGFloat.zero
                ImageRenderer(content: block(element).frame(width: width, alignment: .leading).fixedSize(horizontal: false, vertical: true))
                    .render { size, _ in measured = size.height }
                return measured
            }
            let pages = heights.indices.reduce(into: [(indices: [Int], height: CGFloat)]()) { pages, index in
                switch pages.last {
                case let last? where last.height + spacing + heights[index] <= height:
                    pages[pages.endIndex - 1] = (last.indices + [index], last.height + spacing + heights[index])

                default:
                    pages.append(([index], heights[index]))
                }
            }
            let sink = Sink()
            var callbacks = unsafe CGDataConsumerCallbacks(
                putBytes: { info, buffer, count in
                    guard let info = unsafe info else { return 0 }
                    let sink = unsafe Unmanaged<Sink>.fromOpaque(info).takeUnretainedValue()
                    unsafe sink.bytes.append(contentsOf: UnsafeRawBufferPointer(start: buffer, count: count))
                    return count
                },
                releaseConsumer: nil
            )
            var box = CGRect(origin: .zero, size: page)
            return withExtendedLifetime(sink) {
                guard let consumer = unsafe CGDataConsumer(info: Unmanaged.passUnretained(sink).toOpaque(), cbks: &callbacks),
                    let context = unsafe CGContext(consumer: consumer, mediaBox: &box, nil)
                else { return [] }
                for indices in pages.map(\.indices) {
                    ImageRenderer(
                        content: VStack(alignment: .leading, spacing: spacing) {
                            ForEach(indices, id: \.self) { block(elements[$0]) }
                        }
                        .padding(margin)
                        .frame(width: page.width, height: page.height, alignment: .topLeading)
                    )
                    .render { _, render in
                        context.beginPDFPage(nil)
                        render(context)
                        context.endPDFPage()
                    }
                }
                context.closePDF()
                return sink.bytes
            }
        }
    }

#endif
