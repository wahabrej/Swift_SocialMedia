//
//  SplashViewModel.swift
//  Features/Splash/ViewModel
//
//  Lives in: Features/Splash/ViewModel/SplashViewModel.swift
//
//  Every screen's business logic lives in its ViewModel, never in the View.
//  SplashViewModel's only job: run the intro delay, then tell the
//  AppCoordinator to move on to Authentication.
//
import Combine

import Foundation

@MainActor
final class SplashViewModel: ObservableObject {

    /// Drives the logo's scale/opacity entrance animation in SplashView.
    @Published var isLogoVisible: Bool = false

    /// Starts the splash sequence: fade/scale the logo in, hold briefly,
    /// then hand off to the coordinator to transition to Authentication.
    func start(onFinished: @escaping () -> Void) {
        // Step 1: animate the logo in almost immediately.
        Task {
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1s
            isLogoVisible = true

            // Step 2: hold on the splash screen briefly, like the real app.
            try? await Task.sleep(nanoseconds: 1_400_000_000) // 1.4s
            onFinished()
        }
    }
}
