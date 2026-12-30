public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsAggregateResponseData?
        public var meta: Datadog.LogsResponseMetadata?

        public init(data: Datadog.LogsAggregateResponseData? = nil, meta: Datadog.LogsResponseMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
