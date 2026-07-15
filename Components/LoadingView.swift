//
//  LoadingView.swift
//  Components
//
//  Lives in: Components/LoadingView.swift
//
//  A full-screen semi-transparent overlay with a spinner — used whenever
//  a screen needs to block interaction during a simulated async action
//  (e.g. "logging in", "posting"). Just drop `.loadingOverlay(isLoading:)`
//  on any View.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.25)
                .ignoresSafeArea()

            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                .scaleEffect(1.4)
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: AppRadius.card)
                        .fill(Color.black.opacity(0.6))
                )
        }
        .transition(.opacity)
    }
}

// MARK: - View Extension
// A convenient modifier so any screen can show/hide the loading overlay
// with a single line: `.loadingOverlay(isLoading: viewModel.isLoading)`
extension View {
    func loadingOverlay(isLoading: Bool) -> some View {
        self.overlay {
            if isLoading {
                LoadingView()
            }
        }
        .animation(AppAnimation.standard, value: isLoading)
    }
}

#Preview {
    Color.gray
        .ignoresSafeArea()
        .loadingOverlay(isLoading: true)
}
