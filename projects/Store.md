# Clothing store

**iPhone shopping app** · SwiftUI · Firebase Authentication · Core Data

Two people can choose the same shirt in different sizes. If the cart groups everything by product alone, changing one person’s order changes the other’s too.

In my shopping app, I used Firebase Authentication for sign-in and Core Data for saving the cart and wishlist. The example here isolates just the cart rules. It runs in memory with sample products.

## Try it with a cotton tee

| Action | Medium | Large | Total |
| --- | ---: | ---: | ---: |
| Add one medium | 1 | 0 | ₹799 |
| Add a second medium | 2 | 0 | ₹1,598 |
| Add one large | 2 | 1 | ₹2,397 |
| Remove the large | 2 | 0 | ₹1,598 |

## What the code does

The [cart model](../Sources/PortfolioDemos/ShoppingCart.swift) uses the product and size as a single key. An identical selection increases the existing quantity. A new size gets its own line. Removing the last item removes that line.

Prices stay in integer paise until the [SwiftUI view](../Sources/PortfolioDemos/CartView.swift) formats the amount in rupees. The [five cart tests](../Tests/PortfolioDemosTests/ShoppingCartTests.swift) check merging, different sizes, different prices and removal.

[Run the demos](../DEMOS.md) · [See LMS 2](LMS-2.md) · [Back to my profile](https://github.com/itsrajnishx)
