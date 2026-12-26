import Foundation
import Observation

/// The cart of the app. It stays when the app closes.
@MainActor
@Observable
final class CartStore {
    private static let key = "cart"

    var cart: Cart {
        didSet { defaults.set(try? JSONEncoder().encode(cart), forKey: Self.key) }
    }

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        cart = defaults.data(forKey: Self.key).flatMap { try? JSONDecoder().decode(Cart.self, from: $0) } ?? Cart()
        cart.removeUnknownProducts()
    }
}

extension Decimal {
    /// The prices of the shop are in US dollars.
    var inDollars: String { formatted(.currency(code: "USD").precision(.fractionLength(self == rounded ? 0 : 2))) }

    private var rounded: Decimal {
        var (value, result) = (self, Decimal())
        NSDecimalRound(&result, &value, 0, .plain)
        return result
    }
}
