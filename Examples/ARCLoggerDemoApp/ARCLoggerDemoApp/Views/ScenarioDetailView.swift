//
//  ScenarioDetailView.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import SwiftUI

struct ScenarioDetailView: View {
    // MARK: Private Attributes

    @State private var viewModel: ScenarioDetailViewModel

    // MARK: Initializer

    init(scenario: DemoScenario, runner: any DemoScenarioRunning) {
        _viewModel = State(initialValue: ScenarioDetailViewModel(scenario: scenario, runner: runner))
    }

    // MARK: Public Functions

    var body: some View {
        List {
            Section {
                Text(viewModel.scenario.summary)
                Button("Run Scenario", systemImage: "play.fill") {
                    Task {
                        await viewModel.onTappedRun()
                    }
                }
                .accessibilityHint("Runs the scenario and lists the log entries it produces")
            }
            LogOutputSection(lines: viewModel.lines, hasRun: viewModel.hasRun)
        }
        .navigationTitle(Text(viewModel.scenario.title))
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: viewModel.lines) { _, lines in
            AccessibilityNotification.Announcement(String(localized: "Log entries: \(lines.count)")).post()
        }
    }
}

#Preview {
    NavigationStack {
        ScenarioDetailView(scenario: DemoSampleData.scenario, runner: PreviewScenarioRunner())
    }
}
