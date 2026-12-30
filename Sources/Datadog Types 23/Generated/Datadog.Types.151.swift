public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SpansAggregateBucket]?
        public var meta: Datadog.SpansAggregateResponseMetadata?

        public init(data: [Datadog.SpansAggregateBucket]? = nil, meta: Datadog.SpansAggregateResponseMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
