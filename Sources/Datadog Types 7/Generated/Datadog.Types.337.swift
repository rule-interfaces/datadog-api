public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitConfigSortCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var metric: String

        public init(aggregation: String, metric: String) {
            self.aggregation = aggregation
            self.metric = metric
        }
    }
}
