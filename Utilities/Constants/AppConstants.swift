//
//  AppConstants.swift
//  Utilities/Constants
//
//  Lives in: Utilities/Constants/AppConstants.swift
//
//  Centralized design tokens. Facebook's app uses a very consistent
//  spacing/radius rhythm — defining it here means every screen we build
//  automatically stays visually consistent, instead of guessing
//  padding values screen by screen.
//

import SwiftUI

enum AppSpacing {
    static let xxSmall: CGFloat = 4
    static let xSmall: CGFloat = 8
    static let small: CGFloat = 12
    static let medium: CGFloat = 16
    static let large: CGFloat = 24
    static let xLarge: CGFloat = 32
    static let xxLarge: CGFloat = 48
}

enum AppRadius {
    /// Standard Facebook button / text field corner radius.
    static let button: CGFloat = 6
    /// Slightly larger radius used on cards (Post, Story).
    static let card: CGFloat = 8
    /// Fully rounded — used for profile images and pill buttons.
    static let pill: CGFloat = 999
}

enum AppAnimation {
    static let quick = Animation.easeInOut(duration: 0.18)
    static let standard = Animation.easeInOut(duration: 0.3)
    static let spring = Animation.spring(response: 0.4, dampingFraction: 0.75)
}

enum AppFont {
    // Facebook leans on the system font (San Francisco) at specific weights —
    // we centralize the exact sizes here instead of hardcoding numbers everywhere.
    static let title = Font.system(size: 28, weight: .bold)
    static let headline = Font.system(size: 17, weight: .semibold)
    static let body = Font.system(size: 15, weight: .regular)
    static let subheadline = Font.system(size: 13, weight: .regular)
    static let caption = Font.system(size: 12, weight: .regular)
    static let button = Font.system(size: 17, weight: .semibold)
}
