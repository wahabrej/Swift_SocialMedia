//
//  LoginView.swift
//  Features/Authentication/Login/View
//
//  Lives in: Features/Authentication/Login/View/LoginView.swift
//
//  Matches the real classic Facebook login screen: radial blue-gradient
//  background, large white wordmark, white rounded input fields, a dark
//  navy Log In button, underlined "Forgot Password?" link, and a green
//  "Create New Account" button pinned near the bottom.
//

import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()
    @EnvironmentObject private var router: AuthRouter
    @EnvironmentObject private var coordinator: AppCoordinator

    var body: some View {
        ZStack {

            // MARK: - Background
            // The classic Facebook radial gradient: a lighter blue glow
            // centered behind the logo, fading to a darker navy at the edges.
            RadialGradient(
                colors: [
                    Color(red: 0.35, green: 0.47, blue: 0.75),   // lighter center glow
                    Color(red: 0.20, green: 0.29, blue: 0.55)    // darker outer edge
                ],
                center: .top,
                startRadius: 40,
                endRadius: 520
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: AppSpacing.large) {

                    // MARK: Logo / Wordmark
                    Text("facebook")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.15), radius: 1, x: 0, y: 1)
                        .padding(.top, AppSpacing.xxLarge)

                    // MARK: Input Fields
                    // Plain white rounded fields — matches the reference
                    // image exactly (no icons, no focus-shadow styling here).
                    VStack(spacing: AppSpacing.small) {
                        TextField(
                            "",
                            text: $viewModel.emailOrPhone,
                            prompt: Text("Email or Phone").foregroundColor(.gray)
                        )
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .padding(.horizontal, 14)
                        .frame(height: 46)
                        .background(Color.white)
                        .cornerRadius(4)

                        SecureField(
                            "",
                            text: $viewModel.password,
                            prompt: Text("Password").foregroundColor(.gray)
                        )
                        .padding(.horizontal, 14)
                        .frame(height: 46)
                        .background(Color.white)
                        .cornerRadius(4)
                    }

                    // MARK: Log In Button
                    // Styled to match the reference's dark navy button exactly,
                    // while still driving the real LoginViewModel logic.
                    Button {
                        viewModel.login {
                            coordinator.completeAuthentication()
                        }
                    } label: {
                        ZStack {
                            if viewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Text("Log In")
                                    .font(.system(size: 17, weight: .bold))
                            }
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 46)
                        .background(Color(red: 0.16, green: 0.24, blue: 0.47))
                        .cornerRadius(4)
                    }
                    .disabled(viewModel.isLoading || !viewModel.isFormValid)
                    .opacity(viewModel.isFormValid ? 1.0 : 0.6)
                    .buttonStyle(PressableButtonStyle())

                    // MARK: Forgotten Password Link
                    Button {
                        router.push(.forgotPassword)
                    } label: {
                        Text("Forgotten password?")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white)
                            .underline()
                    }

                    Divider()
                        .background(Color.white.opacity(0.4))
                        .padding(.vertical, AppSpacing.small)

                    // MARK: Create New Account
                    CommonButton(
                        title: "Create New Account",
                        style: .secondary
                    ) {
                        router.push(.signUp)
                    }
                    .padding(.bottom, AppSpacing.large)
                }
                .padding(.horizontal, AppSpacing.large)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }
}

#Preview {
    NavigationStack {
        LoginView()
            .environmentObject(AuthRouter())
            .environmentObject(AppCoordinator())
    }
}
