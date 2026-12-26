import SwiftUI

/// The products of a category.
struct CategoryView: View {
    let category: Category

    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 16)], spacing: 24) {
                ForEach(category.products) { product in
                    NavigationLink(value: product) { ProductCard(product: product) }
                        .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .overlay {
            if category.products.isEmpty {
                ContentUnavailableView(
                    "No \(category.title.lowercased()) products yet", systemImage: "shippingbox",
                    description: Text("Have a look at the shirts, hoodies and hats."))
            }
        }
        .navigationTitle(category.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct ProductCard: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ProductImage(product: product)
            Text(product.name)
                .font(.subheadline.weight(.semibold))
                .lineLimit(2, reservesSpace: true)
            Text(product.price.inDollars)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .contentShape(.rect)
        .accessibilityElement(children: .combine)
    }
}

/// The photos have a white background, so the frame around them is white in dark mode as well.
struct ProductImage: View {
    let product: Product

    var body: some View {
        Color.white
            .aspectRatio(1, contentMode: .fit)
            .overlay { Image(product.id).resizable().scaledToFit().padding(8) }
            .clipShape(.rect(cornerRadius: 16))
            .overlay { RoundedRectangle(cornerRadius: 16).stroke(.separator) }
            .accessibilityHidden(true)
    }
}
