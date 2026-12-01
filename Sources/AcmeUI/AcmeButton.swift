import SwiftUI

/// A button starts an action on the current screen: adding to the cart,
/// paying, confirming. To go to another screen, use a navigation link.
public struct AcmeButton: View {
    /// The button's label.
    public var title: String

    /// Visual emphasis. Use one primary button per screen.
    public var variant: Variant = .primary

    /// Shows a spinner and blocks further taps until the work finishes.
    public var loading: Bool = false

    /// Prevents interaction and dims the button.
    public var disabled: Bool = false

    /// Fires when the button is tapped.
    public var action: () -> Void

    /// Visual emphasis.
    public enum Variant {
        case primary
        case secondary
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.small) {
                if loading {
                    ProgressView()
                        .accessibilityHidden(true)
                }
                Text(title)
            }
            .padding(.horizontal, Spacing.large)
            .padding(.vertical, Spacing.medium)
        }
        .font(Typography.body)
        .foregroundColor(variant == .primary ? Color("TextInverse") : Color("TextPrimary"))
        .background(variant == .primary ? Color("ActionPrimary") : Color("Surface"))
        .cornerRadius(Radius.medium)
        .disabled(disabled || loading)
        .accessibilityValue(loading ? "Busy" : "")
    }
}
