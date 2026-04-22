import Foundation
import GRDB

struct TimeEntry: Identifiable, Codable {
    var id: UUID
    var projectId: UUID
    var startedAt: Date
    var endedAt: Date?
    var note: String?
    var source: EntrySource

    enum EntrySource: String, Codable, DatabaseValueConvertible {
        case hotkey, picker, manual
    }

    var isRunning: Bool { endedAt == nil }

    var duration: TimeInterval {
        (endedAt ?? Date()).timeIntervalSince(startedAt)
    }

    init(
        id: UUID = UUID(),
        projectId: UUID,
        startedAt: Date = Date(),
        source: EntrySource = .hotkey
    ) {
        self.id = id
        self.projectId = projectId
        self.startedAt = startedAt
        self.source = source
    }
}

extension TimeEntry: FetchableRecord, PersistableRecord {
    static var databaseTableName: String { "time_entries" }

    enum Columns {
        static let id = Column(CodingKeys.id)
        static let projectId = Column(CodingKeys.projectId)
        static let startedAt = Column(CodingKeys.startedAt)
        static let endedAt = Column(CodingKeys.endedAt)
        static let note = Column(CodingKeys.note)
        static let source = Column(CodingKeys.source)
    }
}
