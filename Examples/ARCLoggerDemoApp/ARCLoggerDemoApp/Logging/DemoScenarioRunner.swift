//
//  DemoScenarioRunner.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import ARCLogger

/// Runs each scenario through real `ARCLogger` instances.
///
/// Every logger writes to a `ConsoleDestination` (unified log, visible in the Xcode console)
/// and to a `StreamLogDestination`, which is how the demo shows the output on screen.
struct DemoScenarioRunner: DemoScenarioRunning {
    // MARK: Internal Functions

    func run(_ scenario: DemoScenario) async -> [DemoLogLine] {
        let (stream, continuation) = AsyncStream.makeStream(of: DemoLogLine.self)

        emit(scenario, into: continuation)
        continuation.finish()

        var lines: [DemoLogLine] = []
        for await line in stream {
            lines.append(line)
        }
        return lines
    }
}

// MARK: - Private Functions

extension DemoScenarioRunner {
    private typealias Output = AsyncStream<DemoLogLine>.Continuation

    private func emit(_ scenario: DemoScenario, into output: Output) {
        switch scenario {
        case .basicUsage: logBasicUsage(into: output)
        case .metadata: logMetadata(into: output)
        case .privacyDevelopment: logUserData(isProduction: false, into: output)
        case .privacyProduction: logUserData(isProduction: true, into: output)
        case .customConsole: logCustomConsole(into: output)
        case .levelFiltering: logLevelFiltering(into: output)
        case .multipleDestinations: logMultipleDestinations(into: output)
        case .sharedInstance: logSharedInstance()
        case .authenticationFlow: logAuthenticationFlow(into: output)
        }
    }

    private func makeLogger(category: String,
                            isProduction: Bool = false,
                            into output: Output) -> ARCLogger {
        ARCLogger(destinations: [ConsoleDestination(), StreamLogDestination(continuation: output)],
                  category: category,
                  isProduction: isProduction)
    }

    private func logBasicUsage(into output: Output) {
        let logger = makeLogger(category: "Basic", into: output)

        logger.debug("Application starting...")
        logger.info("User interface loaded")
        logger.warning("Cache is getting full")
        logger.error("Failed to load resource")
        logger.critical("Database connection lost")
    }

    private func logMetadata(into output: Output) {
        let logger = makeLogger(category: "Metadata", into: output)

        logger.info("User logged in", metadata: ["userId": .public("USR-12345"),
                                                 "sessionId": .public("abc-def-ghi")])
        logger.info("API request completed", metadata: ["endpoint": .public("/api/users"),
                                                        "method": .public("GET"),
                                                        "statusCode": .public("200"),
                                                        "duration": .public("142ms")])
    }

    private func logUserData(isProduction: Bool, into output: Output) {
        let logger = makeLogger(category: "Privacy", isProduction: isProduction, into: output)

        logger.info("Processing user data", metadata: ["userId": .public("USR-12345"),
                                                       "email": .private("john@example.com"),
                                                       "apiKey": .sensitive("demo-api-key")])
    }

    private func logCustomConsole(into output: Output) {
        let console = ConsoleDestination(minimumLevel: .debug,
                                         includeTimestamp: true,
                                         includeSourceLocation: true,
                                         useEmoji: true)
        let logger = ARCLogger(destinations: [console, StreamLogDestination(continuation: output)],
                               category: "Console")

        logger.info("This log includes file and line info in the console")
    }

    private func logLevelFiltering(into output: Output) {
        let logger = ARCLogger(destinations: [ConsoleDestination(minimumLevel: .warning),
                                              StreamLogDestination(continuation: output,
                                                                   minimumLevel: .warning)],
                               category: "Filtering")

        logger.debug("This won't appear (debug < warning)")
        logger.info("This won't appear (info < warning)")
        logger.warning("This WILL appear")
        logger.error("This WILL appear")
    }

    private func logMultipleDestinations(into output: Output) {
        let logger = ARCLogger(destinations: [ConsoleDestination(),
                                              StreamLogDestination(continuation: output),
                                              StreamLogDestination(continuation: output,
                                                                   minimumLevel: .error)],
                               category: "Destinations")

        logger.info("Info message - appears once")
        logger.error("Error message - appears in both destinations")
    }

    private func logSharedInstance() {
        ARCLogger.shared.info("Message from shared instance")
    }

    private func logAuthenticationFlow(into output: Output) {
        let logger = makeLogger(category: "Auth", into: output)

        logger.info("Login attempt started", metadata: ["username": .private("john_doe"),
                                                        "method": .public("password")])
        logger.debug("Validating credentials...")
        logger.info("Authentication successful", metadata: ["userId": .public("USR-12345"),
                                                            "token": .sensitive("demo-session-token"),
                                                            "expiresIn": .public("3600s")])
        logger.info("Session created", metadata: ["sessionId": .public("sess_abc123"),
                                                  "ip": .private("192.168.1.100"),
                                                  "userAgent": .private("Mozilla/5.0...")])
    }
}
