public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSMetricNameFilterPreviewRequestAttributes
        public let type: Datadog.AWSMetricNameFilterPreviewRequestData.TypeValue

        public init(attributes: Datadog.AWSMetricNameFilterPreviewRequestAttributes) {
            self.attributes = attributes
            self.type = .metricNameFilterPreview
        }

        private init(attributes: Datadog.AWSMetricNameFilterPreviewRequestAttributes, type: Datadog.AWSMetricNameFilterPreviewRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSMetricNameFilterPreviewRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSMetricNameFilterPreviewRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricNameFilterPreview = "metric_name_filter_preview"
    }
}
