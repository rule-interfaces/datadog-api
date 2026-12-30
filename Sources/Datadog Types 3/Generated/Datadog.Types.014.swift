public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostTags: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var tags: [String]?

        public init(host: String? = nil, tags: [String]? = nil) {
            self.host = host
            self.tags = tags
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetTracersResponseMeta: Hashable, Sendable, JSON.Coded {
        public var totalFilteredCount: Int64?

        public init(totalFilteredCount: Int64? = nil) {
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
