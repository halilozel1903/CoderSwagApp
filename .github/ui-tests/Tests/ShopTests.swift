import XCTest

final class ShopTests: AppTestCase {
    func testBuysAShirtAndABeanie() throws {
        open(expecting: "Coder Swag")
        try screenshot("shop")

        tap("Shirts")
        expect("Logo Shirt Red")
        try screenshot("shirts")
        product("Logo Shirt Red").tap()
        tap("L")
        tap("Add to cart")
        expect("Added, add one more")
        try screenshot("product")
        goBack()
        goBack()

        tap("Hats")
        product("Logo Beanie").tap()
        expect("One size")
        tap("Add to cart")
        expect("Added, add one more")

        app.buttons["cart"].firstMatch.tap()
        expect("$41") // 18 + 18 and 5 for shipping
        app.steppers.firstMatch.buttons.element(boundBy: 1).tap()
        expect("$54") // free from 50
        expect("Free")
        try screenshot("cart")

        // The cart is still there after a restart.
        app.terminate()
        open(expecting: "Coder Swag")
        app.buttons["cart"].firstMatch.tap()
        expect("$54")
        tap("Order")
        tap("Empty the cart")
        expect("Your cart is empty")
    }

    func testAnEmptyCategorySaysSo() {
        open(expecting: "Coder Swag")
        tap("Digital")
        expect("No digital products yet")
    }

    private func product(_ name: String) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", name)).firstMatch
    }

    private func goBack() {
        app.navigationBars.buttons.firstMatch.tap()
    }
}
