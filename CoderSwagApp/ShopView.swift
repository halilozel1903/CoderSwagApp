import SwiftUI

/// The first screen: the categories with their pictures, and the way to the cart.
struct ShopView: View {
    @Environment(CartStore.self) private var store
    @State private var showsCart = false

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 320), spacing: 16)], spacing: 16) {
                    ForEach(Category.allCases) { category in
                        NavigationLink(value: category) { CategoryCard(category: category) }
                            .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("Coder Swag")
            .navigationDestination(for: Category.self) { CategoryView(category: $0).toolbar { cartButton } }
            .navigationDestination(for: Product.self) { ProductView(product: $0).toolbar { cartButton } }
            .toolbar { cartButton }
        }
        .tint(.orange)
        .sheet(isPresented: $showsCart) { CartView() }
    }

    private var cartButton: some ToolbarContent {
        ToolbarItem(placement: .primaryAction) {
            Button { showsCart = true } label: {
                HStack(spacing: 4) {
                    Image(systemName: "cart")
                    if !store.cart.isEmpty {
                        Text(store.cart.itemCount, format: .number)
                            .font(.subheadline.bold().monospacedDigit())
                    }
                }
            }
            .accessibilityLabel("Cart, ^[\(store.cart.itemCount) item](inflect: true)")
            .accessibilityIdentifier("cart")
        }
    }
}

private struct CategoryCard: View {
    let category: Category

    var body: some View {
        Color.clear
            .frame(height: 150)
            .overlay { Image(category.rawValue).resizable().scaledToFill() }
            .overlay { Color.black.opacity(0.25) }
            .overlay {
                Text(category.title)
                    .font(.largeTitle.weight(.heavy))
                    .foregroundStyle(.white)
            }
            .clipShape(.rect(cornerRadius: 20))
            .contentShape(.rect)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(category.title)
            .accessibilityAddTraits(.isButton)
    }
}

#Preview {
    ShopView().environment(CartStore())
}
