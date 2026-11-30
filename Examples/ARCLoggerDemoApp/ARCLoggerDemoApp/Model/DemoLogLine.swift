//
//  DemoLogLine.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import ARCLogger
import Foundation

/// A log entry as the demo displays it, with metadata already redacted for its environment.
struct DemoLogLine: Identifiable, Equatable {
    let id: UUID
    let level: LogLevel
    let message: String
    let category: String
    let metadata: [String]
}

// MARK: - LogEntry Mapping

extension DemoLogLine {
    /// Builds a display line from a log entry, redacting metadata with the package's own rules.
    init(entry: LogEntry, isProduction: Bool) {
        self.init(id: UUID(),
                  level: entry.level,
                  message: entry.message,
                  category: entry.category,
                  metadata: entry.metadata
                      .map { "\($0.key): \($0.value.redacted(isProduction: isProduction))" }
                      .sorted())
    }
}
