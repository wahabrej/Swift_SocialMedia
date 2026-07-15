//
//  Router.swift
//  App
//
//  Lives in: App/Router.swift
//
//  Handles navigation WITHIN the Authentication flow (Login <-> Sign Up
//  <-> Forgot Password) using the modern iOS 16+ NavigationStack + NavigationPath
//  API. Screens never import NavigationStack themselves — they just call
//  router.push(...) / router.pop() via @EnvironmentObject.
//
//  A second Router (HomeRouter) will follow the exact same pattern for the
//  Main Tab Bar flow once we build Home/Profile/Menu in a later phase.
//

import SwiftUI
import Combine

/// Every destination reachable within the Authentication flow.
enum AuthRoute: Hashable {
    case login
    case signUp
    case forgotPassword
}

@MainActor
final class AuthRouter: ObservableObject {

    @Published var path = NavigationPath()

    func push(_ route: AuthRoute) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}
