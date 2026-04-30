import SwiftUI
import UIKit

enum AppTheme {
    enum Colors {
        static let appBackground = Color(dynamicLight: UIColor(red: 0.97, green: 0.95, blue: 0.92, alpha: 1.0),
                                         dark: UIColor(red: 0.07, green: 0.07, blue: 0.08, alpha: 1.0))
        static let surface = Color(dynamicLight: UIColor(red: 1.0, green: 0.99, blue: 0.97, alpha: 1.0),
                                   dark: UIColor(red: 0.11, green: 0.11, blue: 0.12, alpha: 1.0))
        static let elevatedSurface = Color(dynamicLight: UIColor(red: 0.99, green: 0.98, blue: 0.95, alpha: 1.0),
                                           dark: UIColor(red: 0.15, green: 0.15, blue: 0.16, alpha: 1.0))
        static let border = Color(dynamicLight: UIColor(red: 0.88, green: 0.85, blue: 0.80, alpha: 1.0),
                                  dark: UIColor(red: 0.25, green: 0.24, blue: 0.22, alpha: 1.0))
        static let primaryText = Color(dynamicLight: UIColor(red: 0.13, green: 0.12, blue: 0.11, alpha: 1.0),
                                       dark: UIColor(red: 0.96, green: 0.95, blue: 0.93, alpha: 1.0))
        static let secondaryText = Color(dynamicLight: UIColor(red: 0.43, green: 0.40, blue: 0.37, alpha: 1.0),
                                         dark: UIColor(red: 0.72, green: 0.70, blue: 0.67, alpha: 1.0))
        static let tertiaryText = Color(dynamicLight: UIColor(red: 0.58, green: 0.55, blue: 0.51, alpha: 1.0),
                                        dark: UIColor(red: 0.55, green: 0.53, blue: 0.49, alpha: 1.0))
        static let accent = Color(dynamicLight: UIColor(red: 0.47, green: 0.35, blue: 0.18, alpha: 1.0),
                                  dark: UIColor(red: 0.84, green: 0.68, blue: 0.42, alpha: 1.0))
        static let accentSoft = Color(dynamicLight: UIColor(red: 0.92, green: 0.86, blue: 0.76, alpha: 1.0),
                                      dark: UIColor(red: 0.30, green: 0.24, blue: 0.18, alpha: 1.0))
        static let success = Color(dynamicLight: UIColor(red: 0.24, green: 0.56, blue: 0.36, alpha: 1.0),
                                   dark: UIColor(red: 0.39, green: 0.76, blue: 0.52, alpha: 1.0))
        static let warning = Color(dynamicLight: UIColor(red: 0.68, green: 0.45, blue: 0.17, alpha: 1.0),
                                   dark: UIColor(red: 0.89, green: 0.62, blue: 0.27, alpha: 1.0))
    }

    enum Spacing {
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 20
        static let xl: CGFloat = 24
        static let xxl: CGFloat = 32
    }

    enum Radius {
        static let sm: CGFloat = 10
        static let md: CGFloat = 16
        static let lg: CGFloat = 22
        static let xl: CGFloat = 28
    }

    enum Shadow {
        static let card = Color.black.opacity(0.08)
    }
}

extension Color {
    init(dynamicLight: UIColor, dark: UIColor) {
        self.init(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? dark : dynamicLight
        })
    }
}
