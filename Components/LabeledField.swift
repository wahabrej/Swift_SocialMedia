//
//  LabeledField.swift
//  Components
//
//  Lives in: Components/LabeledField.swift
//
//  Facebook's Sign Up screen has two rows (Date of birth, Gender) that
//  share the same pattern: a small gray caption label sitting above
//  the actual control. Rather than duplicate that VStack/Text styling
//  twice inside SignUpView, it's a reusable Component — exactly as
//  required: "every custom UI element must be placed inside Components."
//

import SwiftUI

struct LabeledField<Content: View>: View {

    let label: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xxSmall) {
            Text(label)
                .font(AppFont.caption)
                .foregroundColor(AppColors.textSecondary)
                .padding(.leading, 2)

            content
        }
    }
}
