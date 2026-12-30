public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricsConfig: Hashable, Sendable, JSON.Coded {
        public var automuteEnabled: Bool?
        public var collectCloudwatchAlarms: Bool?
        public var collectCustomMetrics: Bool?
        public var collectServiceQuotas: Bool?
        public var enabled: Bool?
        public var metricNameFilters: [Datadog.AWSMetricNameFilters]?
        public var namespaceFilters: Datadog.AWSNamespaceFilters?
        public var resourceTypeTagFilters: [Datadog.AWSResourceTypeTagFilter]?
        public var tagFilters: [Datadog.AWSNamespaceTagFilter]?

        public init(
            automuteEnabled: Bool? = nil,
            collectCloudwatchAlarms: Bool? = nil,
            collectCustomMetrics: Bool? = nil,
            collectServiceQuotas: Bool? = nil,
            enabled: Bool? = nil,
            metricNameFilters: [Datadog.AWSMetricNameFilters]? = nil,
            namespaceFilters: Datadog.AWSNamespaceFilters? = nil,
            resourceTypeTagFilters: [Datadog.AWSResourceTypeTagFilter]? = nil,
            tagFilters: [Datadog.AWSNamespaceTagFilter]? = nil
        ) {
            self.automuteEnabled = automuteEnabled
            self.collectCloudwatchAlarms = collectCloudwatchAlarms
            self.collectCustomMetrics = collectCustomMetrics
            self.collectServiceQuotas = collectServiceQuotas
            self.enabled = enabled
            self.metricNameFilters = metricNameFilters
            self.namespaceFilters = namespaceFilters
            self.resourceTypeTagFilters = resourceTypeTagFilters
            self.tagFilters = tagFilters
        }
    }
}
