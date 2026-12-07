#if canImport(SwiftUI)
    import SwiftUI_Extensions
    import SwiftUI
    import Testing

    enum `Division Tests` {}

    extension `Division Tests` {
        @Suite struct `Accessory division` {
            @Test func `a simulated fold runs along the longer side through the center`() {
                #expect(
                    CGRect(x: 0, y: 0, width: 800, height: 400).division(width: 40)
                        == CGRect(x: 380, y: 0, width: 40, height: 400)
                )
                #expect(
                    CGRect(x: 0, y: 0, width: 400, height: 800).division(width: 40)
                        == CGRect(x: 0, y: 380, width: 400, height: 40)
                )
            }

            @Test func `the environment defaults to no division`() {
                #expect(EnvironmentValues().division == nil)
            }
        }
    }

#endif
