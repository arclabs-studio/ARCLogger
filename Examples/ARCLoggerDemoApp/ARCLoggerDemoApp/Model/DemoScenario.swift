//
//  DemoScenario.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import Foundation

/// A self-contained ARCLogger feature the demo can run.
enum DemoScenario: String, CaseIterable, Identifiable {
    case basicUsage
    case metadata
    case privacyDevelopment
    case privacyProduction
    case customConsole
    case levelFiltering
    case multipleDestinations
    case sharedInstance
    case authenticationFlow

    // MARK: Internal Attributes

    var id: String {
        rawValue
    }

    var title: LocalizedStringResource {
        switch self {
        case .basicUsage: "Basic Usage"
        case .metadata: "Logging with Metadata"
        case .privacyDevelopment: "Privacy in Development"
        case .privacyProduction: "Privacy in Production"
        case .customConsole: "Custom Console Configuration"
        case .levelFiltering: "Filtering by Log Level"
        case .multipleDestinations: "Multiple Destinations"
        case .sharedInstance: "Shared Instance"
        case .authenticationFlow: "Authentication Flow"
        }
    }

    var summary: LocalizedStringResource {
        switch self {
        case .basicUsage:
            "One message at every level, from debug to critical."
        case .metadata:
            "Structured key-value metadata attached to each entry."
        case .privacyDevelopment:
            "Private values stay visible in development. Sensitive values are always redacted."
        case .privacyProduction:
            "Private and sensitive values are both redacted in production."
        case .customConsole:
            "A console destination with timestamps and source location. Check the Xcode console."
        case .levelFiltering:
            "A destination with a warning minimum level drops debug and info entries."
        case .multipleDestinations:
            "Two destinations with different minimum levels. Errors arrive twice."
        case .sharedInstance:
            "ARCLogger.shared writes to the unified log only. Its output appears in the Xcode console."
        case .authenticationFlow:
            "A login flow mixing public, private and sensitive metadata."
        }
    }

    var systemImage: String {
        switch self {
        case .basicUsage: "text.bubble"
        case .metadata: "list.bullet.rectangle"
        case .privacyDevelopment: "eye"
        case .privacyProduction: "eye.slash"
        case .customConsole: "terminal"
        case .levelFiltering: "line.3.horizontal.decrease"
        case .multipleDestinations: "arrow.triangle.branch"
        case .sharedInstance: "square.stack.3d.up"
        case .authenticationFlow: "person.badge.key"
        }
    }
}
