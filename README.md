# Coder Swag

[![CI](https://github.com/halilozel1903/CoderSwagApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/CoderSwagApp/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-0A84FF)
![iOS 17+](https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

A sample shop for iPhone and iPad with shirts, hoodies and hats for developers.

| Shop | Shirts | Product | Cart |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/shop.png" width="220" alt="Shop"> | <img src="docs/screenshots/shirts.png" width="220" alt="Shirts"> | <img src="docs/screenshots/product.png" width="220" alt="Product"> | <img src="docs/screenshots/cart.png" width="220" alt="Cart"> |

## Features

- Categories, products, sizes and a shopping cart.
- The cart adds up the prices, changes quantities and stays when the app closes. Shipping is free from $50.
- The grids fit the width: two columns on a phone, more on an iPad.
- Dark mode, Dynamic Type and VoiceOver.

It is a sample: the order button explains that nothing is sold.

## Run it

Open `CoderSwagApp.xcodeproj` in Xcode 16 or later, choose a simulator and press Run.

## How it is built

| Part | What is in it |
|---|---|
| [`Shop/Catalog.swift`](CoderSwagApp/Shop/Catalog.swift) | Categories, products and sizes |
| [`Shop/Cart.swift`](CoderSwagApp/Shop/Cart.swift) | The rules of the cart, as a value type. Prices are `Decimal`, because `Double` can't hold 0.1 |
| [`CartStore.swift`](CoderSwagApp/CartStore.swift) | The `@Observable` cart that all screens share, saved in `UserDefaults` |
| [`ShopView`](CoderSwagApp/ShopView.swift), [`CategoryView`](CoderSwagApp/CategoryView.swift), [`ProductView`](CoderSwagApp/ProductView.swift), [`CartView`](CoderSwagApp/CartView.swift) | The screens. Links carry a `Category` or a `Product`, and one place decides which screen opens |
| [`Tests`](Tests/ShopTests/ShopTests.swift) | Tests of the catalog and the cart |
| [`.github/ui-tests`](.github/ui-tests/Tests) | A test that buys a shirt and a beanie in the simulator |

The shop itself doesn't import SwiftUI, so its tests also run on Linux:

```bash
swift test
```

To add a product, add its picture to the assets and a line to `Product.all`.

## Contributing

Issues and pull requests are welcome.

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

The code is available under the [MIT License](LICENSE). The product photos and the logos on them come from the Devslopes course that this project started with, and belong to their owners.
