//
//  RootView.swift
//  App
//
//  Lives in: App/RootView.swift
//
//  ★ THE PARENT SCREEN ★
//
//  RootView is the ONLY view that:
//    1. Owns the AppCoordinator (top-level flow switch)
//    2. Owns the AuthRouter (navigation within the Authentication flow)
//    3. Decides what each AuthRoute case actually resolves to
//
//  Everything below just reacts to coordinator.currentFlow — Splash,
//  Login, Sign Up, and (later) the Main Tab Bar never know about each
//  other directly.
//

import SwiftUI

struct RootView: View {

    @StateObject private var coordinator = AppCoordinator()
    @StateObject private var authRouter = AuthRouter()

    var body: some View {
        Group {
            switch coordinator.currentFlow {

            case .splash:
                SplashView()
                    .environmentObject(coordinator)
                    .transition(.opacity)

            case .authentication:
                NavigationStack(path: $authRouter.path) {
                    LoginView()
                        .environmentObject(authRouter)
                        .environmentObject(coordinator)
                        .navigationDestination(for: AuthRoute.self) { route in
                            switch route {
                            case .login:
                                LoginView()
                                    .environmentObject(authRouter)
                                    .environmentObject(coordinator)
                            case .signUp:
                                SignUpView()
                                    .environmentObject(authRouter)
                                    .environmentObject(coordinator)
                            case .forgotPassword:
                                ForgotPasswordView()
                                    .environmentObject(authRouter)
                            }
                        }
                }
                .transition(.opacity)

            case .main:
                // Placeholder until the Main Tab Bar / Home Feed phase is built.
                VStack(spacing: AppSpacing.medium) {
                    Text("🎉 Logged in!")
                        .font(AppFont.title)
                    Text("Main Tab Bar (Feed, Profile, Menu) arrives in the next phase.")
                        .font(AppFont.body)
                        .foregroundColor(AppColors.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, AppSpacing.large)

                    CommonButton(title: "Log Out", style: .outline) {
                        coordinator.logOut()
                    }
                    .padding(.horizontal, AppSpacing.large)
                    .padding(.top, AppSpacing.medium)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(AppColors.primaryBackground.ignoresSafeArea())
                .transition(.opacity)
            }
        }
    }
}

#Preview {
    RootView()
}
