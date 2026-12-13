#if canImport(SwiftUI)
    public import SwiftUI

    extension CGRect {
        public func division(width: CGFloat = 40) -> CGRect {
            self.width >= height
                ? CGRect(x: midX - width / 2, y: minY, width: width, height: height)
                : CGRect(x: minX, y: midY - width / 2, width: self.width, height: width)
        }
    }

#endif
