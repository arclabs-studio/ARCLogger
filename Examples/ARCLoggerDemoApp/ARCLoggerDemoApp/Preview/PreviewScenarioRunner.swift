//
//  PreviewScenarioRunner.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

/// Runner for previews: returns sample lines without logging anything.
struct PreviewScenarioRunner: DemoScenarioRunning {
    func run(_: DemoScenario) async -> [DemoLogLine] {
        DemoSampleData.lines
    }
}
