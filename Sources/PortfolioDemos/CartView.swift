import Foundation
import SwiftUI

/// A self-contained cart with sample products. Everything stays in memory.
public struct CartView: View {
    @State private var product = ShoppingCart.Product.tee
    @State private var size = ShoppingCart.Size.medium
    @State private var cart = ShoppingCart()

    public init() {}

    public var body: some View {
        Form {
            Section("Choose an item") {
                Picker("Product", selection: $product) {
                    ForEach(ShoppingCart.Product.allCases, id: \.self) { item in
                        Text(item.rawValue).tag(item)
                    }
                }
                Picker("Size", selection: $size) {
                    ForEach(ShoppingCart.Size.allCases, id: \.self) { value in
                        Text(value.rawValue).tag(value)
                    }
                }
                .pickerStyle(.segmented)
                Button("Add to cart · \(price(product.priceInPaise))") {
                    cart.add(.init(product: product, size: size))
                }
                .buttonStyle(.borderedProminent)
            }
            Section("Your cart") {
                if cart.lines.isEmpty {
                    Label("Your cart is empty", systemImage: "bag")
                        .foregroundStyle(.secondary)
                }
                ForEach(cart.lines) { line in
                    let title = "\(line.id.product.rawValue) · \(line.id.size.rawValue)"
                    Stepper {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(title)
                            Text("\(line.quantity) × \(price(line.id.product.priceInPaise))")
                                .font(.subheadline).foregroundStyle(.secondary)
                        }
                    } onIncrement: {
                        cart.add(line.id)
                    } onDecrement: {
                        cart.removeOne(line.id)
                    }
                    .accessibilityLabel(title)
                    .accessibilityValue(String(line.quantity))
                }
                LabeledContent("Total", value: price(cart.totalInPaise))
                    .font(.headline)
            }
        }
        .formStyle(.grouped)
        .tint(.indigo)
    }

    private func price(_ paise: Int) -> String {
        (Decimal(paise) / 100).formatted(.currency(code: "INR"))
    }
}

#Preview("Cart by size") {
    CartView()
}
