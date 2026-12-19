/// Sample products use integer paise. Size is part of a variant’s identity.
public struct ShoppingCart {
    public enum Product: String, CaseIterable {
        case tee = "Cotton tee"
        case hoodie = "Hoodie"

        public var priceInPaise: Int {
            switch self {
            case .tee: return 79_900
            case .hoodie: return 149_900
            }
        }
    }

    public enum Size: String, CaseIterable {
        case small = "S", medium = "M", large = "L"
    }

    public struct Variant: Hashable {
        public let product: Product
        public let size: Size

        public init(product: Product, size: Size) {
            self.product = product
            self.size = size
        }
    }

    public struct Line: Identifiable, Equatable {
        public let id: Variant
        public fileprivate(set) var quantity: Int
        public var subtotalInPaise: Int { id.product.priceInPaise * quantity }
    }

    public private(set) var lines: [Line] = []

    public init() {}

    public mutating func add(_ variant: Variant) {
        if let index = lines.firstIndex(where: { $0.id == variant }) {
            lines[index].quantity += 1
        } else {
            lines.append(Line(id: variant, quantity: 1))
        }
    }

    public mutating func removeOne(_ variant: Variant) {
        guard let index = lines.firstIndex(where: { $0.id == variant }) else { return }
        if lines[index].quantity == 1 {
            lines.remove(at: index)
        } else {
            lines[index].quantity -= 1
        }
    }

    public var totalInPaise: Int {
        lines.reduce(0) { $0 + $1.subtotalInPaise }
    }
}
