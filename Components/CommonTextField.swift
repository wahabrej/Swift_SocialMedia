//
//  CommonTextField.swift
//  Components
//
//  Lives in: Components/CommonTextField.swift
//
//  ONE text field component reused across Login, Sign Up, Create Post,
//  Comments, Settings — anywhere text input is needed. Handles:
//    • An optional SF Symbol icon on the left
//    • Secure (password) mode with a show/hide eye toggle
//    • A soft shadow + border color that animates when focused
//      (this is the "TextFields must have beautiful shadows" requirement)
//

import SwiftUI

struct CommonTextField: View {

    let placeholder: String
    @Binding var text: String
    var icon: String? = nil
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default

    // Tracks whether this specific field currently has keyboard focus,
    // so we can animate its border/shadow when the user taps into it.
    @FocusState private var isFocused: Bool

    // Only relevant when isSecure == true — toggles dot/plain text display.
    @State private var isTextVisible: Bool = false

    var body: some View {
        HStack(spacing: AppSpacing.xSmall) {
            if let icon {
                Image(systemName: icon)
                    .foregroundColor(AppColors.textSecondary)
                    .frame(width: 20)
            }

            Group {
                if isSecure && !isTextVisible {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                }
            }
            .keyboardType(keyboardType)
            .autocapitalization(.none)
            .focused($isFocused)
            .font(AppFont.body)
            .foregroundColor(AppColors.textPrimary)

            if isSecure {
                Button {
                    isTextVisible.toggle()
                } label: {
                    Image(systemName: isTextVisible ? "eye.slash.fill" : "eye.fill")
                        .foregroundColor(AppColors.textSecondary)
                }
            }
        }
        .padding(.horizontal, AppSpacing.medium)
        .frame(height: 44) // Matches CommonButton height for visual alignment
        .background(AppColors.inputBackground)
        .cornerRadius(AppRadius.button)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.button)
                .stroke(isFocused ? AppColors.facebookBlue : Color.clear, lineWidth: 1.5)
        )
        // The "beautiful shadow" requirement — subtle, and only visible
        // enough to lift the field off the background without looking heavy.
        .shadow(
            color: Color.black.opacity(isFocused ? 0.08 : 0.04),
            radius: isFocused ? 6 : 3,
            x: 0,
            y: 2
        )
        .animation(AppAnimation.quick, value: isFocused)
    }
}

#Preview {
    VStack(spacing: 16) {
        CommonTextField(placeholder: "Mobile number or email", text: .constant(""), icon: "envelope")
        CommonTextField(placeholder: "Password", text: .constant(""), icon: "lock", isSecure: true)
    }
    .padding()
    .background(AppColors.primaryBackground)
}
