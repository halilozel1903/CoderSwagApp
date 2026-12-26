import Foundation
import Testing
@testable import Shop

@Suite("Catalog")
struct CatalogTests {
    @Test func everyProductHasItsOwnID() {
        #expect(Set(Product.all.map(\.id)).count == Product.all.count)
        #expect(Product.find("hat02")?.name == "Logo Hat Black")
        #expect(Product.find("socks") == nil)
    }

    @Test func categoriesHoldTheirProducts() {
        #expect(Category.allCases.map(\.products.count) == [5, 4, 4, 0])
    }

    @Test func hatsHaveOneSize() {
        #expect(Category.hats.products.allSatisfy(\.sizes.isEmpty))
        #expect(Category.shirts.products.allSatisfy { $0.sizes == Size.allCases })
    }
}

@Suite("Cart")
struct CartTests {
    private let shirt = Category.shirts.products[0] // 18
    private let hoodie = Category.hoodies.products[0] // 32
    private let hat = Category.hats.products[0]

    @Test func addingTheSameSizeRaisesTheQuantity() {
        var cart = Cart()
        cart.add(shirt, size: .medium)
        cart.add(shirt, size: .medium)
        cart.add(shirt, size: .large)
        cart.add(hat, size: nil)
        #expect(cart.lines.map(\.quantity) == [2, 1, 1])
        #expect(cart.itemCount == 4)
    }

    @Test func shippingIsFreeFromFifty() {
        var cart = Cart()
        #expect(cart.total == 0)
        cart.add(shirt, size: .small)
        #expect(cart.shipping == 5)
        #expect(cart.total == 23)
        cart.add(hoodie, size: .small)
        #expect(cart.subtotal == 50)
        #expect(cart.total == 50)
    }

    @Test func quantitiesHaveLimits() throws {
        var cart = Cart()
        for _ in 1...12 { cart.add(shirt, size: .small) }
        let id = try #require(cart.lines.first?.id)
        #expect(cart.itemCount == Cart.maximumQuantity)
        cart.setQuantity(99, of: id)
        #expect(cart.itemCount == Cart.maximumQuantity)
        cart.setQuantity(0, of: id)
        #expect(cart.isEmpty)
    }

    @Test func aStoredCartReturns() throws {
        var cart = Cart()
        cart.add(hoodie, size: .extraLarge)
        cart.add(hat, size: nil)
        let returned = try JSONDecoder().decode(Cart.self, from: JSONEncoder().encode(cart))
        #expect(returned == cart)
    }

    @Test func productsThatAreGoneLeaveTheCart() throws {
        let stored = #"{"lines": [{"productID": "socks", "quantity": 2}, {"productID": "hat01", "quantity": 1}]}"#
        var cart = try JSONDecoder().decode(Cart.self, from: Data(stored.utf8))
        cart.removeUnknownProducts()
        #expect(cart.lines.map(\.productID) == ["hat01"])
    }
}
