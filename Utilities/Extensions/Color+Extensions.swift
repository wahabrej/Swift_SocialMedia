//
//  Color+Extensions.swift
//  Utilities/Extensions
//
//  Lives in: Utilities/Extensions/Color+Extensions.swift
//
//  A single helper that lets us define ONE Color that automatically
//  swaps between a light-mode value and a dark-mode value.
//  This is what powers full Dark Mode support across the whole app
//  without writing "if colorScheme == .dark" checks in every View.
//

import SwiftUI

extension Color {

    /// Creates a Color that resolves differently depending on the
    /// current system appearance (Light / Dark Mode).
    init(light: Color, dark: Color) {
        self.init(UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor(dark)
                : UIColor(light)
        })
    }
}
