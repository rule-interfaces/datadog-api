public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMQueryOptions: Hashable, Sendable, JSON.Coded {
        public var timeOffset: Int64?
        public var timezone: String?

        public init(timeOffset: Int64? = nil, timezone: String? = nil) {
            self.timeOffset = timeOffset
            self.timezone = timezone
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMQueryPageOptions: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}
