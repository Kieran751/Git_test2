import Foundation
import GRDB

struct Project: Identifiable, Codable, Hashable {
    var id: UUID
    var name: String
    var client: String?
    var colorHex: String
    var hotkeySlot: Int?
    var isArchived: Bool
    var createdAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        client: String? = nil,
        colorHex: String = "#007AFF",
        hotkeySlot: Int? = nil
    ) {
        self.id = id
        self.name = name
        self.client = client
        self.colorHex = colorHex
        self.hotkeySlot = hotkeySlot
        self.isArchived = false
        self.createdAt = Date()
    }
}

extension Project: FetchableRecord, PersistableRecord {
    static var databaseTableName: String { "projects" }
}
