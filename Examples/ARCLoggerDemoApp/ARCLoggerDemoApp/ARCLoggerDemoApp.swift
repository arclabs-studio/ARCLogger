//
//  ARCLoggerDemoApp.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import SwiftUI

@main struct ARCLoggerDemoApp: App {
    // MARK: Private Attributes

    private let runner: any DemoScenarioRunning = DemoScenarioRunner()

    // MARK: Public Functions

    var body: some Scene {
        WindowGroup {
            ScenarioListView(runner: runner)
        }
    }
}
