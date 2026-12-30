public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var namespaces: [Datadog.AWSMetricNameFilterPreviewNamespace]

        public init(namespaces: [Datadog.AWSMetricNameFilterPreviewNamespace]) {
            self.namespaces = namespaces
        }
    }
}
