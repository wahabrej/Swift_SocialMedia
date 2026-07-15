//
//  swift_uiApp.swift
//  App
//
//  Lives in: App/swift_uiApp.swift
//
//  The @main entry point — kept intentionally thin. It only hands off
//  to RootView, which owns all real flow/navigation logic.
//

import SwiftUI

@main
struct swift_uiApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
