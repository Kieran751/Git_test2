# TimeTrack

A keyboard-first macOS menu bar time tracker.

## Requirements

- macOS 14.0+
- Xcode 15+

## Setup

1. Open `TimeTrack.xcodeproj` in Xcode
2. Xcode will automatically resolve SPM dependencies (GRDB.swift, KeyboardShortcuts)
3. Set your development team in **Signing & Capabilities**
4. Build and run (`⌘R`)

## Architecture

| Layer | Role |
|---|---|
| `Models/` | GRDB-backed `Project` and `TimeEntry` structs + migrations |
| `Services/` | `TimerService` (state), `HotkeyService`, `SlackService`, `SummaryScheduler`, `SleepWakeObserver` |
| `UI/` | `MenuBarView` popover, `PreferencesView` (4 tabs), `ProjectPickerView`, `NoteInputView` |

Data is stored in `~/Library/Application Support/TimeTrack/timetrack.sqlite`.