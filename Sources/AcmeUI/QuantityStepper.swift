import SwiftUI

/// Chooses how many of something to buy, one step at a time.
public struct QuantityStepper: View {
    /// The chosen quantity.
    @Binding public var value: Int

    /// The quantities allowed.
    public var range: ClosedRange<Int> = 1...99

    public var body: some View {
        HStack(spacing: 12) {
            Button {
                value = max(range.lowerBound, value - 1)
            } label: {
                Image(systemName: "minus")
            }
            Text("\(value)")
                .font(.system(size: 17, weight: .semibold))
                .frame(minWidth: 32)
            Button {
                value = min(range.upperBound, value + 1)
            } label: {
                Image(systemName: "plus")
            }
        }
        .padding(8)
        .background(Color(red: 0.93, green: 0.94, blue: 0.96))
        .cornerRadius(8)
    }
}
