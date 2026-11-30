//
//  LogLineRow.swift
//  ARCLoggerDemoApp
//
//  Created by ARC Labs Studio on 30/11/2026.
//

import SwiftUI

struct LogLineRow: View {
    // MARK: Internal Attributes

    let line: DemoLogLine

    // MARK: Public Functions

    var body: some View {
        VStack(alignment: .leading) {
            Label {
                Text(line.level.description)
            } icon: {
                Image(systemName: line.level.systemImage)
                    .foregroundStyle(.secondary)
            }
            .font(.caption.bold())
            Text(line.message)
                .font(.body)
            ForEach(line.metadata, id: \.self) { item in
                Text(item)
                    .font(.caption.monospaced())
            }
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    List {
        LogLineRow(line: DemoSampleData.line)
    }
}
