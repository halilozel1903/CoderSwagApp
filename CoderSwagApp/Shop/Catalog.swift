import Foundation

/// A part of the shop. The raw value is also the name of its picture.
enum Category: String, CaseIterable, Identifiable, Sendable {
    case shirts, hoodies, hats, digital

    var id: Self { self }
    var title: String { rawValue.capitalized }
    var products: [Product] { Product.all.filter { $0.category == self } }
}

enum Size: String, CaseIterable, Codable, Identifiable, Sendable {
    case small = "S"
    case medium = "M"
    case large = "L"
    case extraLarge = "XL"

    var id: Self { self }
}

/// Something to buy. The id is also the name of its picture.
struct Product: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let category: Category
    /// Money is a Decimal: with a Double, 0.1 + 0.2 is not 0.3.
    let price: Decimal
    let details: String

    /// Hats have one size.
    var sizes: [Size] { category == .hats ? [] : Size.allCases }

    static func find(_ id: String) -> Product? { all.first { $0.id == id } }

    static let all = [
        Product(id: "shirt01", name: "Logo Shirt Black", category: .shirts, price: 18, details: "Black shirt with an orange logo."),
        Product(id: "shirt02", name: "Badge Shirt Light Gray", category: .shirts, price: 19, details: "Light gray shirt with a round badge."),
        Product(id: "shirt03", name: "Logo Shirt Red", category: .shirts, price: 18, details: "Red shirt with a white logo."),
        Product(id: "shirt04", name: "Hustle Delegate Gray", category: .shirts, price: 18, details: "Gray shirt with a line of Swift for people who know delegates."),
        Product(id: "shirt05", name: "Studios Shirt Black", category: .shirts, price: 18, details: "Black shirt with a framed print."),
        Product(id: "hoodie01", name: "Logo Hoodie Gray", category: .hoodies, price: 32, details: "Dark gray hoodie with a zip and a white logo."),
        Product(id: "hoodie02", name: "Logo Hoodie Red", category: .hoodies, price: 32, details: "Red hoodie with a zip and a white logo."),
        Product(id: "hoodie03", name: "Name Hoodie Gray", category: .hoodies, price: 32, details: "Gray hoodie with a zip and the name in two colors."),
        Product(id: "hoodie04", name: "Name Hoodie Black", category: .hoodies, price: 32, details: "Black hoodie without a zip."),
        Product(id: "hat01", name: "Logo Beanie", category: .hats, price: 18, details: "Black beanie for cold offices."),
        Product(id: "hat02", name: "Logo Hat Black", category: .hats, price: 22, details: "Black cap with a red logo."),
        Product(id: "hat03", name: "Logo Hat White", category: .hats, price: 22, details: "White cap with a red logo."),
        Product(id: "hat04", name: "Logo Snapback", category: .hats, price: 20, details: "Black snapback with a gray visor."),
    ]
}
