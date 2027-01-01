public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveOrderAttributes: Hashable, Sendable, JSON.Coded {
        public var archiveIds: [String]

        public init(archiveIds: [String]) {
            self.archiveIds = archiveIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsListResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
