#if canImport(SwiftUI)
    import SwiftUI
    import SwiftUI_Extensions
    import Testing

    enum `Filter Tests` {}

    extension `Filter Tests` {
        @Suite struct `A filter` {
            @Test func `toggle and summary build`() {
                var on = true
                let isOn = Binding {
                    on
                } set: {
                    on = $0
                }
                _ = Text(verbatim: "Filter").filter(isOn: isOn) { Button(String("Unread")) {} }
                _ = Text(verbatim: "Filtered by").filter(summary: Text(verbatim: "Unread")) {}
                isOn.wrappedValue.toggle()
                #expect(!on)
            }
        }
    }

#endif
