public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewNamespace: Hashable, Sendable, JSON.Coded {
        public var filters: [Datadog.AWSMetricNameFilterPreviewFilterMatch]
        public var metrics: [Datadog.AWSMetricNameFilterPreviewMetric]
        public var namespace: String

        public init(filters: [Datadog.AWSMetricNameFilterPreviewFilterMatch], metrics: [Datadog.AWSMetricNameFilterPreviewMetric], namespace: String) {
            self.filters = filters
            self.metrics = metrics
            self.namespace = namespace
        }
    }
}
