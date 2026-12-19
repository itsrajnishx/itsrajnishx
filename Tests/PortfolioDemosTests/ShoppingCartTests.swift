import XCTest
import PortfolioDemos

final class ShoppingCartTests: XCTestCase {
    private let medium = ShoppingCart.Variant(product: .tee, size: .medium)
    private let large = ShoppingCart.Variant(product: .tee, size: .large)
    private let hoodie = ShoppingCart.Variant(product: .hoodie, size: .medium)

    func testIdenticalVariantsMerge() {
        var cart = ShoppingCart()
        cart.add(medium)
        cart.add(medium)
        XCTAssertEqual(cart.lines.count, 1)
        XCTAssertEqual(cart.lines.first?.quantity, 2)
        XCTAssertEqual(cart.totalInPaise, 159_800)
    }

    func testChangingSizeCreatesAnotherLine() {
        var cart = ShoppingCart()
        cart.add(medium)
        cart.add(large)
        XCTAssertEqual(cart.lines.map(\.id), [medium, large])
        XCTAssertEqual(cart.lines.map(\.quantity), [1, 1])
    }

    func testDifferentProductsOfTheSameSizeHaveIndependentPrices() {
        var cart = ShoppingCart()
        cart.add(medium)
        cart.add(hoodie)
        XCTAssertEqual(cart.lines.count, 2)
        XCTAssertEqual(cart.totalInPaise, 229_800)
    }

    func testRemovingOneChangesOnlyItsOwnQuantity() {
        var cart = ShoppingCart()
        cart.add(medium)
        cart.add(large)
        cart.add(medium)
        cart.removeOne(medium)
        XCTAssertEqual(cart.lines.map(\.quantity), [1, 1])
        XCTAssertEqual(cart.totalInPaise, 159_800)
    }

    func testLastRemovalClearsTheLineAndNeverGoesNegative() {
        var cart = ShoppingCart()
        cart.add(large)
        cart.removeOne(medium)
        XCTAssertEqual(cart.totalInPaise, 79_900)
        cart.removeOne(large)
        cart.removeOne(large)
        XCTAssertTrue(cart.lines.isEmpty)
        XCTAssertEqual(cart.totalInPaise, 0)
    }
}
