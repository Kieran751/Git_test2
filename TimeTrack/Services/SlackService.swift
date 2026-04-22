import Foundation

final class SlackService {
    static let shared = SlackService()
    private init() {}

    func postSummary(webhookURL: URL, entries: [TimeEntry], projects: [Project]) async throws {
        // TODO: step 9
    }

    func postTest(webhookURL: URL) async throws {
        // TODO: step 9
    }
}
