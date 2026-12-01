# AcmeUI

The Acme design system for SwiftUI, used by the Acme iOS app.

Source: <https://github.com/acme/ios>.

## Installing

Add the package in Xcode with File → Add Package Dependencies.

## Examples

```swift
AcmeButton("Add to cart") { cart.add(product) }
```

```swift
// The loading state blocks further taps.
AcmeButton("Paying…", loading: true) {}
```

```swift
QuantityStepper(value: $quantity, range: 1...10)
```
