import Foundation

/// What is in the shopping cart.
struct Cart: Equatable, Codable, Sendable {
    struct Line: Identifiable, Hashable, Codable, Sendable {
        let productID: String
        let size: Size?
        var quantity: Int

        /// The same shirt in another size is another line.
        var id: String { "\(productID)-\(size?.rawValue ?? "one size")" }
        var product: Product? { Product.find(productID) }
        var total: Decimal { (product?.price ?? 0) * Decimal(quantity) }
    }

    static let maximumQuantity = 10
    static let freeShippingFrom: Decimal = 50
    static let shippingPrice: Decimal = 5

    private(set) var lines: [Line] = []

    var isEmpty: Bool { lines.isEmpty }
    var itemCount: Int { lines.reduce(0) { $0 + $1.quantity } }
    var subtotal: Decimal { lines.reduce(0) { $0 + $1.total } }
    var shipping: Decimal { isEmpty || subtotal >= Self.freeShippingFrom ? 0 : Self.shippingPrice }
    var total: Decimal { subtotal + shipping }

    mutating func add(_ product: Product, size: Size?) {
        let line = Line(productID: product.id, size: size, quantity: 1)
        if let index = lines.firstIndex(where: { $0.id == line.id }) {
            lines[index].quantity = min(lines[index].quantity + 1, Self.maximumQuantity)
        } else {
            lines.append(line)
        }
    }

    /// Zero removes the line.
    mutating func setQuantity(_ quantity: Int, of id: Line.ID) {
        guard let index = lines.firstIndex(where: { $0.id == id }) else { return }
        if quantity > 0 {
            lines[index].quantity = min(quantity, Self.maximumQuantity)
        } else {
            lines.remove(at: index)
        }
    }

    mutating func removeAll() { lines = [] }

    /// Products can leave the shop while they are in a stored cart.
    mutating func removeUnknownProducts() { lines.removeAll { $0.product == nil } }
}
