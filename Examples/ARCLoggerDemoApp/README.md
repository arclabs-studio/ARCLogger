# ARCLoggerDemoApp

Demo application for ARCLogger.

## Requirements

- Xcode 16.0+
- iOS 17.0+

## Running the Example

1. Open `ARCLoggerDemoApp.xcodeproj` in Xcode
2. The package is referenced locally from the parent directory
3. Select a simulator and press Run (⌘R)

Each scenario writes to the unified log (visible in the Xcode console) and to an on-screen list.

## Features Demonstrated

- **Basic Usage**: one message at every log level
- **Logging with Metadata**: structured key-value metadata
- **Privacy in Development / Production**: `.public`, `.private` and `.sensitive` redaction
- **Custom Console Configuration**: `ConsoleDestination` with timestamps and source location
- **Filtering by Log Level**: `minimumLevel` on a destination
- **Multiple Destinations**: one logger writing to several destinations
- **Shared Instance**: `ARCLogger.shared`
- **Authentication Flow**: a realistic flow mixing privacy levels
- **Custom Destination**: `StreamLogDestination` forwards entries into an `AsyncStream`

## Project Structure

```
ARCLoggerDemoApp/
├── ARCLoggerDemoApp.swift           # App entry point and composition root
├── Model/                           # DemoScenario, DemoLogLine
├── Logging/                         # DemoScenarioRunner, StreamLogDestination
├── ViewModel/                       # ScenarioDetailViewModel
├── Views/                           # Scenario list, detail and log rows
├── Preview/                         # Sample data for previews
└── Assets.xcassets/
```

## Regenerating the Project

The Xcode project is generated with [XcodeGen](https://github.com/yonaskolb/XcodeGen) from
`project.yml`. After adding or removing files, run:

```bash
xcodegen generate
```
