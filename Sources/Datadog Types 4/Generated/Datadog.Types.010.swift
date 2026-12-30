public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsQueryFilter: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var indexes: [String]?
        public var query: String?
        public var storageTier: Datadog.LogsQueryFilter.StorageTier?
        public var to: String?

        public init(from: String? = nil, indexes: [String]? = nil, query: String? = nil, storageTier: Datadog.LogsQueryFilter.StorageTier? = nil, to: String? = nil) {
            self.from = from
            self.indexes = indexes
            self.query = query
            self.storageTier = storageTier
            self.to = to
        }
    }
}

extension Datadog.LogsQueryFilter.StorageTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indexes": .indexes
            case "online-archives": .onlineArchives
            case "flex": .flex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexes: "indexes"
        case .onlineArchives: "online-archives"
        case .flex: "flex"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsQueryFilter {
    public enum StorageTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexes
        case onlineArchives
        case flex
        case other(String)
    }
}
