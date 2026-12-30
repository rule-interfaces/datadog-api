public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyNetworkQueryCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.V1EventsAggregation
        public var metric: String

        public init(aggregation: Datadog.V1EventsAggregation, metric: String) {
            self.aggregation = aggregation
            self.metric = metric
        }
    }
}
