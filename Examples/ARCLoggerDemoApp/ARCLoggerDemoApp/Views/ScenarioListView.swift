//
//  ScenarioListView.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import SwiftUI

struct ScenarioListView: View {
    // MARK: Internal Attributes

    let runner: any DemoScenarioRunning

    // MARK: Public Functions

    var body: some View {
        NavigationStack {
            List(DemoScenario.allCases) { scenario in
                NavigationLink(value: scenario) {
                    Label {
                        Text(scenario.title)
                    } icon: {
                        Image(systemName: scenario.systemImage)
                    }
                }
            }
            .navigationTitle("ARCLogger")
            .navigationDestination(for: DemoScenario.self) { scenario in
                ScenarioDetailView(scenario: scenario, runner: runner)
            }
        }
    }
}

#Preview {
    ScenarioListView(runner: PreviewScenarioRunner())
}
