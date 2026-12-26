import SwiftUI

/// A product with its sizes and the button to buy it.
struct ProductView: View {
    let product: Product

    @Environment(CartStore.self) private var store
    @State private var size = Size.medium
    @State private var added = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ProductImage(product: product)
                HStack(alignment: .firstTextBaseline) {
                    Text(product.name).font(.title2.bold())
                    Spacer()
                    Text(product.price.inDollars).font(.title2)
                }
                Text(product.details).foregroundStyle(.secondary)
                if product.sizes.isEmpty {
                    Label("One size", systemImage: "ruler").foregroundStyle(.secondary)
                } else {
                    Picker("Size", selection: $size) {
                        ForEach(product.sizes) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .padding()
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .safeAreaInset(edge: .bottom) {
            Button {
                store.cart.add(product, size: product.sizes.isEmpty ? nil : size)
                added += 1
            } label: {
                Label(added == 0 ? "Add to cart" : "Added, add one more", systemImage: added == 0 ? "cart.badge.plus" : "checkmark")
                    .frame(maxWidth: 528)
                    .contentTransition(.symbolEffect(.replace))
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
        }
        .sensoryFeedback(.success, trigger: added)
        .onChange(of: size) { added = 0 }
        .navigationTitle(product.category.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
