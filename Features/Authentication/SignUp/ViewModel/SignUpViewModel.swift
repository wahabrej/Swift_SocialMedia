//
//  SignUpViewModel.swift
//  Features/Authentication/SignUp/ViewModel
//
//  Lives in: Features/Authentication/SignUp/ViewModel/SignUpViewModel.swift
//

import Foundation
import Combine

@MainActor
final class SignUpViewModel: ObservableObject {

    // MARK: - Form State
    // A single @Published struct (instead of 6 separate @Published vars)
    // keeps the View's bindings short: $form.firstName, $form.password, etc.
    @Published var form = SignUpFormModel()

    // MARK: - UI State
    @Published var isLoading: Bool = false
    @Published var showDatePickerSheet: Bool = false

    // MARK: - Computed
    var isFormValid: Bool { form.isValid }

    // MARK: - Actions

    /// Simulates account creation with a short artificial delay —
    /// no real networking, per project requirements.
    func signUp(onSuccess: @escaping () -> Void) {
        guard isFormValid else { return }
        isLoading = true

        Task {
            try? await Task.sleep(nanoseconds: 1_400_000_000) // 1.4s simulated request
            isLoading = false
            onSuccess()
        }
    }
}
