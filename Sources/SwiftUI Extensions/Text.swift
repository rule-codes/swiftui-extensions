#if canImport(SwiftUI)
    public import SwiftUI

    extension Text {
        @MainActor
        public func filter<Options: View>(isOn: Binding<Bool>, @ViewBuilder options: () -> Options) -> some View {
            FilterToggle(title: self, isOn: isOn, options: options())
        }

        @MainActor
        public func filter(summary: Text, action: @escaping () -> Void) -> some View {
            FilterButton(title: self, summary: summary, action: action)
        }
    }

    private struct FilterToggle<Options: View>: View {
        let title: Text
        let isOn: Binding<Bool>
        let options: Options
    }

    extension FilterToggle {
        var body: some View {
            Toggle(isOn: isOn) {
                Label {
                    title
                } icon: {
                    Image(systemName: "line.3.horizontal.decrease")
                }
                .labelStyle(.iconOnly)
            }
            .toggleStyle(.button)
            .contextMenu { options }
        }
    }

    private struct FilterButton: View {
        let title: Text
        let summary: Text
        let action: () -> Void
    }

    extension FilterButton {
        var body: some View {
            Button(action: action) {
                VStack(alignment: .leading, spacing: 0) {
                    title.foregroundStyle(.primary)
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
