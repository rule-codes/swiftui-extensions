#if canImport(SwiftUI)
    public import SwiftUI

    extension View {
        /// Offers the resting height and the expanded detent; with no expanded detent the sheet stays where it is.
        public func detents(resting: CGFloat?, otherwise: PresentationDetent = .medium, expanded: PresentationDetent? = .large) -> some View {
            modifier(RestingDetents(resting: resting, otherwise: otherwise, expanded: expanded))
        }
    }

    private struct RestingDetents: ViewModifier {
        let resting: CGFloat?
        let otherwise: PresentationDetent
        let expanded: PresentationDetent?
        @State private var stand = Stand.smaller
    }

    extension RestingDetents {
        private var smaller: PresentationDetent { resting.map { .height($0.rounded(.up)) } ?? otherwise }

        private var detents: Set<PresentationDetent> {
            var detents: Set = [smaller]
            if let expanded { detents.insert(expanded) }
            if case .expanded(let current) = stand { detents.insert(current) }
            return detents
        }
    }

    private enum Stand: Hashable {
        case smaller
        case expanded(PresentationDetent)
    }

    extension RestingDetents {

        func body(content: Content) -> some View {
            content
                .presentationDetents(detents, selection: $stand[dynamicMember: \.[smaller]])
                .presentationBackgroundInteraction(.enabled(upThrough: smaller))
        }
    }

    extension Stand {

        subscript(smaller: PresentationDetent) -> PresentationDetent {
            get { if case .expanded(let current) = self { current } else { smaller } }
            set { self = newValue == smaller ? .smaller : .expanded(newValue) }
        }
    }

#endif
