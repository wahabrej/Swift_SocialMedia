//
//  LoginViewModel.swift
//  Features/Authentication/Login/ViewModel
//
//  Lives in: Features/Authentication/Login/ViewModel/LoginViewModel.swift
//

import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {

    // MARK: - Form State
    @Published var emailOrPhone: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false

    // MARK: - Validation
    // Simple non-empty check — no real auth per project requirements.
    var isFormValid: Bool {
        !emailOrPhone.isEmpty && !password.isEmpty
    }

    // MARK: - Actions
    /// Simulates a login network call with a short artificial delay,
    /// then hands control back to whoever called it (the View).
    func login(onSuccess: @escaping () -> Void) {
        guard isFormValid else { return }
        isLoading = true

        Task {
            try? await Task.sleep(nanoseconds: 1_200_000_000) // 1.2s simulated network delay
            isLoading = false
            onSuccess()
        }
    }
}
