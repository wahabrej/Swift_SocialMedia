//
//  AuthService.swift
//  Services
//
//  Lives in: Services/AuthService.swift
//
//  Intentionally a STUB — same reasoning as APIService. LoginViewModel
//  and SignUpViewModel call into this protocol so the UI layer is
//  already wired for a real auth provider (Firebase, custom backend, etc.)
//  to be dropped in later without touching any View code.
//

import Foundation

protocol AuthServiceProtocol {
    // Real implementations would add:
    // func login(email: String, password: String) async throws -> User
    // func signUp(...) async throws -> User
}

final class AuthService: AuthServiceProtocol {
    static let shared = AuthService()
    private init() {}

    // Intentionally left unimplemented — UI-only project.
}
