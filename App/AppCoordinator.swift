//
//  AppCoordinator.swift
//  App
//
//  Lives in: App/AppCoordinator.swift
//
//  The TOP-LEVEL coordinator. While Router (below) handles push/pop
//  navigation WITHIN a flow (e.g. Login -> Sign Up), AppCoordinator
//  handles switching between entire FLOWS: Splash -> Authentication -> Main.
//  This distinction matters because those transitions aren't a normal push —
//  they replace the whole screen, usually with a cross-fade.
//
import Combine

import SwiftUI

/// The three top-level flows the app can be in.
enum AppFlow {
    case splash
    case authentication
    case main
}

@MainActor
final class AppCoordinator: ObservableObject {

    @Published private(set) var currentFlow: AppFlow = .splash

    /// Called by SplashViewModel once its intro animation/timer finishes.
    func finishSplash() {
        withAnimation(AppAnimation.standard) {
            currentFlow = .authentication
        }
    }

    /// Called after a successful login or sign-up.
    func completeAuthentication() {
        withAnimation(AppAnimation.standard) {
            currentFlow = .main
        }
    }

    /// Called from Settings -> Log Out.
    func logOut() {
        withAnimation(AppAnimation.standard) {
            currentFlow = .authentication
        }
    }
}
