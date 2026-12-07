#if canImport(SwiftUI)
    public import SwiftUI

    extension CGRect {
        /// The band of the given width through the centre of this frame, running along its longer side: vertical
        /// when the frame is at least as wide as it is tall, horizontal otherwise.
        public func division(width: CGFloat = 40) -> CGRect {
            self.width >= height
                ? CGRect(x: midX - width / 2, y: minY, width: width, height: height)
                : CGRect(x: minX, y: midY - width / 2, width: self.width, height: width)
        }
    }

#endif
