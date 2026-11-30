//
//  LogLevel+Display.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import ARCLogger

extension LogLevel {
    /// SF Symbol that represents the level in the demo output.
    var systemImage: String {
        switch self {
        case .debug: "ladybug"
        case .info: "info.circle"
        case .warning: "exclamationmark.triangle"
        case .error: "xmark.octagon"
        case .critical: "flame"
        }
    }
}
