import SwiftUI

/// Spacing steps, matching the `--acme-space-*` tokens on the web.
public enum Spacing {
    public static let small: CGFloat = 8
    public static let medium: CGFloat = 12
    public static let large: CGFloat = 20
}

/// Corner radii, matching the `--acme-radius-*` tokens.
public enum Radius {
    public static let medium: CGFloat = 8
}

/// Type steps, matching the `--acme-font-*` tokens.
public enum Typography {
    public static let body = Font.system(size: 16, weight: .semibold)
}
