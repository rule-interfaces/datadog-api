public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEventsQueryOptions: Hashable, Sendable, JSON.Coded {
        public var timeOffset: Int64?

        public init(timeOffset: Int64? = nil) {
            self.timeOffset = timeOffset
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEventsQueryPageOptions: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}
