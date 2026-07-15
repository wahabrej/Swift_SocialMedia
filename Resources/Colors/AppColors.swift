//
//  AppColors.swift
//  Resources/Colors
//
//  Lives in: Resources/Colors/AppColors.swift
//
//  Every color used anywhere in the app is defined ONCE, here.
//  These values are matched to Facebook's actual iOS app palette.
//  If Facebook ever tweaks their blue, we update ONE line — not 40 files.
//

import SwiftUI

enum AppColors {

    // MARK: - Brand Colors
    // Facebook's signature blue — used for primary actions, links, active icons.
    static let facebookBlue = Color(
        light: Color(red: 0.094, green: 0.467, blue: 0.949),   // #1877F2
        dark:  Color(red: 0.184, green: 0.514, blue: 0.973)    // slightly brighter for dark bg contrast
    )

    // The green "Create Account" / positive-action color.
    static let facebookGreen = Color(
        light: Color(red: 0.259, green: 0.718, blue: 0.165),   // #42B72A
        dark:  Color(red: 0.298, green: 0.769, blue: 0.192)
    )

    // MARK: - Background Colors
    static let primaryBackground = Color(
        light: Color(red: 0.945, green: 0.949, blue: 0.961),   // #F0F2F5
        dark:  Color(red: 0.094, green: 0.098, blue: 0.102)    // #18191A
    )

    static let secondaryBackground = Color(
        light: .white,
        dark:  Color(red: 0.141, green: 0.145, blue: 0.149)    // #242526 (card background)
    )

    // MARK: - Text Colors
    static let textPrimary = Color(
        light: Color(red: 0.02, green: 0.02, blue: 0.02),      // #050505
        dark:  Color(red: 0.898, green: 0.902, blue: 0.922)    // #E4E6EB
    )

    static let textSecondary = Color(
        light: Color(red: 0.396, green: 0.404, blue: 0.42),    // #65676B
        dark:  Color(red: 0.690, green: 0.702, blue: 0.722)    // #B0B3B8
    )

    // MARK: - Utility Colors
    static let divider = Color(
        light: Color(red: 0.878, green: 0.882, blue: 0.894),   // #E0E1E4
        dark:  Color(red: 0.243, green: 0.247, blue: 0.251)    // #3E3F41
    )

    static let inputBackground = Color(
        light: Color(red: 0.965, green: 0.969, blue: 0.976),   // #F5F6F7
        dark:  Color(red: 0.216, green: 0.220, blue: 0.227)    // #373839
    )

    static let shimmerBase = Color(
        light: Color(red: 0.902, green: 0.906, blue: 0.914),
        dark:  Color(red: 0.20, green: 0.20, blue: 0.21)
    )
}
