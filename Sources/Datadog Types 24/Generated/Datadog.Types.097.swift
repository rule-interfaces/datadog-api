public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_23
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsAndMetricTagConfigurationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricsAndMetricTagConfigurations]?
        public var included: [Datadog.MetricIngestedIndexedVolume]?
        public var links: Datadog.MetricsListResponseLinks?
        public var meta: Datadog.MetricPaginationMeta?

        public init(
            data: [Datadog.MetricsAndMetricTagConfigurations]? = nil,
            included: [Datadog.MetricIngestedIndexedVolume]? = nil,
            links: Datadog.MetricsListResponseLinks? = nil,
            meta: Datadog.MetricPaginationMeta? = nil
        ) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
