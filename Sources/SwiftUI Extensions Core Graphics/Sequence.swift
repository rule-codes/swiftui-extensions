#if canImport(SwiftUI)
    public import Byte
    import CoreGraphics
    public import SwiftUI
    public import SwiftUI_Extensions

    extension Sequence {
        @MainActor
        public func pdf<Block: View>(
            page: CGSize = .a4,
            margin: CGFloat = 56,
            spacing: CGFloat = 12,
            @ViewBuilder block: @escaping (Element) -> Block
        ) -> [Byte] {
            let width = page.width - 2 * margin
            let height = page.height - 2 * margin
            let sink = Sink()
            var callbacks = unsafe CGDataConsumerCallbacks(
                putBytes: { info, buffer, count in
                    guard let info = unsafe info else { return 0 }
                    let sink = unsafe Unmanaged<Sink>.fromOpaque(info).takeUnretainedValue()
                    unsafe UnsafeRawBufferPointer(start: buffer, count: count).withMemoryRebound(to: Byte.self) { unsafe sink.bytes.append(contentsOf: $0) }
                    return count
                },
                releaseConsumer: nil
            )
            var box = CGRect(origin: .zero, size: page)
            return withExtendedLifetime(sink) {
                guard let consumer = unsafe CGDataConsumer(info: Unmanaged.passUnretained(sink).toOpaque(), cbks: &callbacks),
                    let context = unsafe CGContext(consumer: consumer, mediaBox: &box, nil)
                else { return [] }
                var used: CGFloat?
                for element in self {
                    ImageRenderer(content: block(element).frame(width: width, alignment: .leading).fixedSize(horizontal: false, vertical: true))
                        .render { size, render in
                            let top: CGFloat
                            switch used {
                            case let used? where used + spacing + size.height <= height:
                                top = used + spacing

                            case .some:
                                context.endPDFPage()
                                context.beginPDFPage(nil)
                                top = 0

                            case nil:
                                context.beginPDFPage(nil)
                                top = 0
                            }
                            used = top + size.height
                            context.saveGState()
                            context.translateBy(x: margin, y: page.height - margin - top - size.height)
                            render(context)
                            context.restoreGState()
                        }
                }
                if used != nil { context.endPDFPage() }
                context.closePDF()
                return sink.bytes
            }
        }
    }

#endif
