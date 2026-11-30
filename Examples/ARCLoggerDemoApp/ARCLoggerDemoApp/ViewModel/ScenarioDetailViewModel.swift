//
//  ScenarioDetailViewModel.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import Observation

@MainActor @Observable final class ScenarioDetailViewModel {
    // MARK: Internal Attributes

    let scenario: DemoScenario

    private(set) var lines: [DemoLogLine] = []
    private(set) var hasRun = false

    // MARK: Private Attributes

    private let runner: any DemoScenarioRunning

    // MARK: Initializer

    init(scenario: DemoScenario, runner: any DemoScenarioRunning) {
        self.scenario = scenario
        self.runner = runner
    }

    // MARK: Internal Functions

    func onTappedRun() async {
        lines = await runner.run(scenario)
        hasRun = true
    }
}
