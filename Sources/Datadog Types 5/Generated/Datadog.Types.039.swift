public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricSearchResponseResults: Hashable, Sendable, JSON.Coded {
        public var metrics: [String]?

        public init(metrics: [String]? = nil) {
            self.metrics = metrics
        }
    }
}
