import Foundation
import Observation

@Observable
final class TimerService {
    static let shared = TimerService()

    private(set) var currentEntry: TimeEntry?
    private(set) var currentProject: Project?
    private(set) var todayEntries: [TimeEntry] = []
    private(set) var elapsedSeconds: Int = 0

    private var tickTimer: Timer?

    private init() {}

    // MARK: - Public API (implemented in step 3)

    func start(project: Project, source: TimeEntry.EntrySource = .hotkey) {
        // TODO: step 3
    }

    func stop() {
        // TODO: step 3
    }

    func pauseResume() {
        // TODO: step 3
    }

    func switchProject(_ project: Project) {
        stop()
        start(project: project)
    }

    func refreshTodayEntries() {
        // TODO: step 3
    }
}
