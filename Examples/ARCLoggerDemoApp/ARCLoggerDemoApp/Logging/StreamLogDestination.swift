//
//  StreamLogDestination.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import ARCLogger

/// A custom `LogDestination` that forwards every entry into an `AsyncStream`.
///
/// `write(_:isProduction:)` is synchronous and may be called from any isolation, so the
/// destination only yields a value into the stream's continuation. The consumer reads the
/// stream from its own isolation.
struct StreamLogDestination: LogDestination {
    // MARK: Internal Attributes

    let minimumLevel: LogLevel

    // MARK: Private Attributes

    private let continuation: AsyncStream<DemoLogLine>.Continuation

    // MARK: Initializer

    init(continuation: AsyncStream<DemoLogLine>.Continuation,
         minimumLevel: LogLevel = .debug) {
        self.continuation = continuation
        self.minimumLevel = minimumLevel
    }

    // MARK: Internal Functions

    func write(_ entry: LogEntry, isProduction: Bool) {
        guard entry.level >= minimumLevel else { return }

        continuation.yield(DemoLogLine(entry: entry, isProduction: isProduction))
    }
}
