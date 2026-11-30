//
//  DemoSampleData.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import Foundation

/// Centralized sample data for previews.
enum DemoSampleData {
    static let scenario = DemoScenario.authenticationFlow

    static let line = DemoLogLine(id: UUID(),
                                  level: .info,
                                  message: "Authentication successful",
                                  category: "Auth",
                                  metadata: ["expiresIn: 3600s", "token: <sensitive>", "userId: USR-12345"])

    static let lines = [DemoLogLine(id: UUID(),
                                    level: .debug,
                                    message: "Validating credentials...",
                                    category: "Auth",
                                    metadata: []),
                        line,
                        DemoLogLine(id: UUID(),
                                    level: .error,
                                    message: "Failed to load resource",
                                    category: "Auth",
                                    metadata: [])]
}
