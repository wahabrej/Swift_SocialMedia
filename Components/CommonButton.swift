//
//  CommonButton.swift
//  Components
//
//  Lives in: Components/CommonButton.swift
//
//  ONE button component used everywhere in the app (Login, Sign Up,
//  Create Post, Settings...). Supports a primary style (Facebook blue),
//  a secondary style (Facebook green), a loading spinner state, and a
//  soft "press down" scale animation — matching how Facebook's real
//  buttons feel when tapped.
//

import SwiftUI

/// The two visual styles CommonButton supports.
enum CommonButtonStyle {
    case primary    // Facebook blue — used for Log In, Save, Post
    case secondary  // Facebook green — used for Create New Account
    case outline    // Bordered, transparent background — used for less dominant actions
}

struct CommonButton: View {

    let title: String
    var style: CommonButtonStyle = .primary
    var isLoading: Bool = false
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: foregroundColor))
                } else {
                    Text(title)
                        .font(AppFont.button)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 44) // Facebook's standard control height
            .foregroundColor(foregroundColor)
            .background(backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.button)
                    .stroke(style == .outline ? AppColors.facebookBlue : .clear, lineWidth: 1.5)
            )
            .cornerRadius(AppRadius.button)
        }
        // ButtonStyle gives us the "press down" scale feedback for free.
        .buttonStyle(PressableButtonStyle())
        .disabled(isLoading || !isEnabled)
        .opacity(isEnabled ? 1.0 : 0.5)
        .animation(AppAnimation.quick, value: isEnabled)
    }

    private var backgroundColor: Color {
        switch style {
        case .primary: return AppColors.facebookBlue
        case .secondary: return AppColors.facebookGreen
        case .outline: return .clear
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary, .secondary: return .white
        case .outline: return AppColors.facebookBlue
        }
    }
}

// MARK: - Pressable Button Style
// A tiny reusable ButtonStyle that scales the button down slightly
// while it's being pressed — this single modifier is what makes
// every button in the app feel "alive" instead of static.
struct PressableButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(AppAnimation.quick, value: configuration.isPressed)
    }
}

#Preview {
    VStack(spacing: 16) {
        CommonButton(title: "Log In", style: .primary) {}
        CommonButton(title: "Create New Account", style: .secondary) {}
        CommonButton(title: "Learn More", style: .outline) {}
        CommonButton(title: "Loading...", isLoading: true) {}
        CommonButton(title: "Disabled", isEnabled: false) {}
    }
    .padding()
}
