# SwiftUI demos

Two interactive Xcode previews and a standalone Swift script explore decisions from my iOS projects. They use sample data and run locally without signing in.

[Appointment picker](Sources/PortfolioDemos/AppointmentPicker.swift) · [Shopping cart](Sources/PortfolioDemos/CartView.swift) · [Next class](examples/NextClass.swift) · [Latest build](https://github.com/itsrajnishx/itsrajnishx/actions/workflows/swift.yml)

## Run the previews

On a Mac with Xcode 15 or newer, clone this repository and open the package.

```sh
git clone https://github.com/itsrajnishx/itsrajnishx.git
cd itsrajnishx
open Package.swift
```

Choose a compatible iPhone simulator or Mac as the run destination. Open either view under `Sources/PortfolioDemos`. Choose **Editor → Canvas** and start the live preview. The package targets iOS 17 and macOS 14 or later.

### 1. Pick an appointment

In [AppointmentPicker.swift](Sources/PortfolioDemos/AppointmentPicker.swift), choose **10:00** on Wednesday. Switch to Thursday. The summary disappears, even though 10:00 is available on both dates. Select Friday to see the empty schedule.

The [selection model](Sources/PortfolioDemos/AppointmentSelection.swift) distinguishes changing the date from refreshing the same day. A refresh keeps the selected time only while it’s available.

[Read the MediBook walkthrough](projects/MediBook.md) · [See the booking tests](Tests/PortfolioDemosTests/AppointmentSelectionTests.swift)

### 2. Add a second size

In [CartView.swift](Sources/PortfolioDemos/CartView.swift), add two medium tees and one large tee. The cart has two lines, three items and a total of ₹2,397. Decrease the large tee’s quantity once. The medium line stays at two and the total drops to ₹1,598.

The [cart model](Sources/PortfolioDemos/ShoppingCart.swift) uses product and size together as the line ID. It adds prices in integer paise and formats them as rupees only for display.

[Read the store walkthrough](projects/Store.md) · [See the cart tests](Tests/PortfolioDemosTests/ShoppingCartTests.swift)

### 3. Find the next class

Run these commands from the repository root on your Mac.

```sh
swift test
swift examples/NextClass.swift
```

The first command builds the previews and runs ten XCTest cases. The second checks eight timetable scenarios and prints `Next class: Computer Vision in Lab 3`. It uses a fixed time in Jaipur so that the result is the same wherever you run it.

[Read the LMS 2 walkthrough](projects/LMS-2.md) · [See the script](examples/NextClass.swift)

---

[Back to my profile](https://github.com/itsrajnishx) · [LinkedIn](https://www.linkedin.com/in/rajnish-meena/)
