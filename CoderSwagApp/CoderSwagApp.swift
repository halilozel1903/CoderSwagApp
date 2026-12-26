import SwiftUI

@main
struct CoderSwagApp: App {
    @State private var store = CartStore()

    var body: some Scene {
        WindowGroup {
            ShopView()
                .environment(store)
        }
    }
}
