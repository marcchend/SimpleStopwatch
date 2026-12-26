# SimpleStopwatch: iOS stopwatch with Apple Shortcuts

A minimal SwiftUI stopwatch for iPhone that can also be driven by **Siri and the Shortcuts app**, through Apple's **App Intents** framework.

## Features

- Start, stop and reset, with an `MM:SS.cc` display
- Animated progress ring while the stopwatch is running
- Three actions available in the Shortcuts app, sharing the same stopwatch as the interface

The app interface and Siri phrases are in French.

## Shortcuts

| Action | Intent | What it returns |
|---|---|---|
| Start the stopwatch | `StartStopwatchIntent` | Siri confirmation |
| Stop the stopwatch | `StopStopwatchIntent` | Siri confirmation with the time |
| Get the stopwatch value | `GetStopwatchValueIntent` | Elapsed seconds (`Double`) and a spoken message |

The value returned by the third action can be passed to other Shortcuts actions, for example to save it to a file or send it in a message.

Examples of Siri phrases (the app must be named *Chronomètre*):

- "Démarre le chronomètre dans Chronomètre"
- "Arrête le chronomètre dans Chronomètre"
- "Quel est le temps du chronomètre dans Chronomètre"

## How it works

```
StopwatchManager.shared (@MainActor singleton)
        ├── ContentView (SwiftUI interface)
        └── App Intents (start / stop / get value)
```

The interface and the intents read and write the same `StopwatchManager`, so a stopwatch started from Siri is the one shown in the app.

| File | Role |
|---|---|
| `StopwatchApp.swift` | App entry point |
| `ContentView.swift` | SwiftUI interface |
| `StopwatchManager.swift` | Stopwatch logic and shared state |
| `StopwatchIntents.swift` | App Intents and `AppShortcutsProvider` |

## Getting started

Requirements: Xcode 15 or later, iOS 17 or later.

The repository contains the Swift sources only, without an Xcode project.

1. In Xcode, create a new **App** project (SwiftUI, Swift) and set its display name to *Chronomètre*.
2. Delete the generated `ContentView.swift` and `...App.swift` files.
3. Add the four `.swift` files from this repository.
4. Set the minimum deployment target to iOS 17.
5. Build and run on a simulator or a device.

Then open the Shortcuts app and search for *Chronomètre* to find the three actions.

## Limitations

The stopwatch state is kept in memory only: it is lost if iOS terminates the app.
