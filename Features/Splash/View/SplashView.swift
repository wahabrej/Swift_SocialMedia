//
//  SplashView.swift
//  Features/Splash/View
//
//  Lives in: Features/Splash/View/SplashView.swift
//
//  The very first screen the user sees. Matches Facebook's real splash
//  behavior: solid brand-blue background, the wordmark scales and fades
//  in, then the app automatically continues to the Authentication flow.
//

import SwiftUI

struct SplashView: View {

    @StateObject private var viewModel = SplashViewModel()
    @EnvironmentObject private var coordinator: AppCoordinator

    var body: some View {
        ZStack {
            AppColors.facebookBlue
                .ignoresSafeArea()

            Text("facebook")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                // The entrance animation: starts small & invisible,
                // then springs up to full size — matches iOS launch feel.
                .scaleEffect(viewModel.isLogoVisible ? 1.0 : 0.6)
                .opacity(viewModel.isLogoVisible ? 1.0 : 0.0)
                .animation(AppAnimation.spring, value: viewModel.isLogoVisible)
        }
        .onAppear {
            viewModel.start {
                coordinator.finishSplash()
            }
        }
    }
}

#Preview {
    SplashView()
        .environmentObject(AppCoordinator())
}
