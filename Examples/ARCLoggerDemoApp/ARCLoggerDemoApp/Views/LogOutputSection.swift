//
//  LogOutputSection.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import SwiftUI

struct LogOutputSection: View {
    // MARK: Internal Attributes

    let lines: [DemoLogLine]
    let hasRun: Bool

    // MARK: Public Functions

    var body: some View {
        Section("Output") {
            if lines.isEmpty {
                ContentUnavailableView(hasRun ? "No Entries on Screen" : "Not Run Yet",
                                       systemImage: "text.alignleft",
                                       description: Text(hasRun
                                           ? "This scenario produced no entries for the on-screen destination."
                                           : "Run the scenario to see its log entries."))
            } else {
                ForEach(lines) { line in
                    LogLineRow(line: line)
                }
            }
        }
    }
}

#Preview {
    List {
        LogOutputSection(lines: DemoSampleData.lines, hasRun: true)
    }
}
