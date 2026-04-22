import Foundation
import GRDB

final class AppDatabase {
    static let shared = AppDatabase()

    let dbQueue: DatabaseQueue

    private init() {
        let url = Self.databaseURL()
        do {
            dbQueue = try DatabaseQueue(path: url.path)
            try migrate(dbQueue)
        } catch {
            fatalError("Database initialisation failed: \(error)")
        }
    }

    private static func databaseURL() -> URL {
        let appSupport = FileManager.default
            .urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let dir = appSupport.appendingPathComponent("TimeTrack", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir.appendingPathComponent("timetrack.sqlite")
    }

    private func migrate(_ db: DatabaseQueue) throws {
        var migrator = DatabaseMigrator()

        migrator.registerMigration("v1_initial") { db in
            try db.create(table: "projects") { t in
                t.primaryKey("id", .blob).notNull()
                t.column("name", .text).notNull()
                t.column("client", .text)
                t.column("colorHex", .text).notNull().defaults(to: "#007AFF")
                t.column("hotkeySlot", .integer)
                t.column("isArchived", .boolean).notNull().defaults(to: false)
                t.column("createdAt", .datetime).notNull()
            }

            try db.create(table: "time_entries") { t in
                t.primaryKey("id", .blob).notNull()
                t.column("projectId", .blob)
                    .notNull()
                    .references("projects", onDelete: .cascade)
                t.column("startedAt", .datetime).notNull()
                t.column("endedAt", .datetime)
                t.column("note", .text)
                t.column("source", .text).notNull().defaults(to: "hotkey")
            }

            // Enforce only one running entry at a time at the DB level.
            // CASE expression evaluates to 1 for running rows and NULL for stopped ones;
            // NULL values don't participate in uniqueness checks.
            try db.execute(sql: """
                CREATE UNIQUE INDEX idx_one_running
                ON time_entries ((CASE WHEN endedAt IS NULL THEN 1 END))
                """)
        }

        try migrator.migrate(db)
    }
}
