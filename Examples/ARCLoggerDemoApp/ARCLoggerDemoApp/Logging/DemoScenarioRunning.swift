//
//  DemoScenarioRunning.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

/// Runs a demo scenario and returns the log lines it produced.
protocol DemoScenarioRunning: Sendable {
    func run(_ scenario: DemoScenario) async -> [DemoLogLine]
}
