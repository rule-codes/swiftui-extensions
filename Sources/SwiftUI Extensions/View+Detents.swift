#if canImport(SwiftUI)
    public import SwiftUI

    extension View {
        /// Offers the resting height and the expanded detent; with no expanded detent the sheet stays at rest.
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

        private var detents: Set<PresentationDetent> { Set([smaller] + (expanded.map { [$0] } ?? [])) }
    }

    private enum Stand: Hashable {
        case smaller, expanded
    }

    extension RestingDetents {

        func body(content: Content) -> some View {
            content
                .presentationDetents(detents, selection: $stand[dynamicMember: \.[smaller, expanded ?? smaller]])
                .presentationBackgroundInteraction(.enabled(upThrough: smaller))
        }
    }

    extension Stand {

        subscript(smaller: PresentationDetent, expanded: PresentationDetent) -> PresentationDetent {
            get { self == .expanded ? expanded : smaller }
            set { self = newValue == expanded && newValue != smaller ? .expanded : .smaller }
        }
    }

#endif
