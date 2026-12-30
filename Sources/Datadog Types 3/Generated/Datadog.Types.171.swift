public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricCollectionV2DTODataAttributesMetricsItems: Hashable, Sendable, JSON.Coded {
        public var metricId: String?
        public var metricName: String?

        public init(metricId: String? = nil, metricName: String? = nil) {
            self.metricId = metricId
            self.metricName = metricName
        }
    }
}
