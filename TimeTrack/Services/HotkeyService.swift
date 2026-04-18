import Foundation
import KeyboardShortcuts

// MARK: - Shortcut names

extension KeyboardShortcuts.Name {
    static let project1 = Self("project1", default: .init(.one,   modifiers: [.control, .option]))
    static let project2 = Self("project2", default: .init(.two,   modifiers: [.control, .option]))
    static let project3 = Self("project3", default: .init(.three, modifiers: [.control, .option]))
    static let project4 = Self("project4", default: .init(.four,  modifiers: [.control, .option]))
    static let project5 = Self("project5", default: .init(.five,  modifiers: [.control, .option]))
    static let project6 = Self("project6", default: .init(.six,   modifiers: [.control, .option]))
    static let project7 = Self("project7", default: .init(.seven, modifiers: [.control, .option]))
    static let project8 = Self("project8", default: .init(.eight, modifiers: [.control, .option]))
    static let project9 = Self("project9", default: .init(.nine,  modifiers: [.control, .option]))
    static let pauseResume   = Self("pauseResume",   default: .init(.space,  modifiers: [.control, .option]))
    static let stopTimer     = Self("stopTimer",     default: .init(.period, modifiers: [.control, .option]))
    static let addNote       = Self("addNote",       default: .init(.n,      modifiers: [.control, .option]))
    static let projectPicker = Self("projectPicker", default: .init(.p,      modifiers: [.control, .option]))
}

// All slot names in order so we can index them 1-9.
extension KeyboardShortcuts.Name {
    static let projectSlots: [KeyboardShortcuts.Name] = [
        .project1, .project2, .project3, .project4, .project5,
        .project6, .project7, .project8, .project9,
    ]
}

// MARK: - Service

final class HotkeyService {
    static let shared = HotkeyService()
    private init() {}

    func register() {
        // TODO: step 5 — wire each shortcut to TimerService / picker actions
    }
}
