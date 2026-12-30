public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagCardinalitiesMeta: Hashable, Sendable, JSON.Coded {
        public var metricName: String?

        public init(metricName: String? = nil) {
            self.metricName = metricName
        }
    }
}
