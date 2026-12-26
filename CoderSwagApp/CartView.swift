import SwiftUI

/// The lines of the cart with their quantities, and the total.
struct CartView: View {
    @Environment(CartStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var isOrdered = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.cart.lines) { LineRow(line: $0) }
                        .onDelete { offsets in
                            for id in offsets.map({ store.cart.lines[$0].id }) { store.cart.setQuantity(0, of: id) }
                        }
                }
                if !store.cart.isEmpty {
                    Section {
                        LabeledContent("Products", value: store.cart.subtotal.inDollars)
                        LabeledContent("Shipping", value: store.cart.shipping == 0 ? String(localized: "Free") : store.cart.shipping.inDollars)
                        LabeledContent("Total", value: store.cart.total.inDollars).bold()
                    } footer: {
                        Text("Shipping is free from \(Cart.freeShippingFrom.inDollars).")
                    }
                }
            }
            .overlay {
                if store.cart.isEmpty {
                    ContentUnavailableView("Your cart is empty", systemImage: "cart", description: Text("Add something nice from the shop."))
                }
            }
            .safeAreaInset(edge: .bottom) {
                if !store.cart.isEmpty {
                    Button { isOrdered = true } label: { Text("Order").frame(maxWidth: 528) }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .padding()
                }
            }
            .navigationTitle("Cart")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } }
            }
            .alert("This is a sample shop", isPresented: $isOrdered) {
                Button("Empty the cart", role: .destructive) { store.cart.removeAll() }
                Button("Keep the cart", role: .cancel) {}
            } message: {
                Text("Nothing is sold or charged.")
            }
        }
        .tint(.orange)
    }
}

private struct LineRow: View {
    let line: Cart.Line
    @Environment(CartStore.self) private var store

    var body: some View {
        if let product = line.product {
            HStack(spacing: 12) {
                ProductImage(product: product).frame(width: 64)
                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name).font(.subheadline.weight(.semibold))
                    Text("\(line.size?.rawValue ?? String(localized: "One size")) · \(line.total.inDollars)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(line.quantity, format: .number).monospacedDigit()
                Stepper("Quantity of \(product.name)", value: quantity, in: 0...Cart.maximumQuantity)
                    .labelsHidden()
            }
        }
    }

    private var quantity: Binding<Int> {
        Binding { line.quantity } set: { store.cart.setQuantity($0, of: line.id) }
    }
}
