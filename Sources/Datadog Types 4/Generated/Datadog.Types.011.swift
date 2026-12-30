import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsQueryOptions: Hashable, Sendable, JSON.Coded {
        @Named("timeOffset")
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
    public struct LogsAggregateRequestPage: Hashable, Sendable, JSON.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}
