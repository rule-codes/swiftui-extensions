#if canImport(SwiftUI)
    public import SwiftUI

    extension Text {
        /// A toggle shown as the filter icon and titled by this text, whose context menu holds the filter's options.
        public func filter<Options: View>(isOn: Binding<Bool>, @ViewBuilder options: () -> Options) -> some View {
            Toggle(isOn: isOn) {
                Label {
                    self
                } icon: {
                    Image(systemName: "line.3.horizontal.decrease")
                }
                .labelStyle(.iconOnly)
            }
            .toggleStyle(.button)
            .contextMenu { options() }
        }

        /// A button that shows this text as the filter's label above its summary, in the tint, with a chevron.
        public func filter(summary: Text, action: @escaping () -> Void) -> some View {
            Button(action: action) {
                VStack(alignment: .leading, spacing: 0) {
                    foregroundStyle(.primary)
                    HStack(spacing: 3) {
                        summary
                        Image(systemName: "chevron.down").imageScale(.small)
                    }
                    .foregroundStyle(.tint)
                }
                .font(.caption)
                .lineLimit(1)
            }
        }
    }

#endif
