public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSMetricNameFilterPreviewResponseAttributes
        public var id: String
        public let type: Datadog.AWSMetricNameFilterPreviewResponseData.TypeValue

        public init(attributes: Datadog.AWSMetricNameFilterPreviewResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricNameFilterPreview
        }

        private init(attributes: Datadog.AWSMetricNameFilterPreviewResponseAttributes, id: String, type: Datadog.AWSMetricNameFilterPreviewResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AWSMetricNameFilterPreviewResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSMetricNameFilterPreviewResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricNameFilterPreview = "metric_name_filter_preview"
    }
}
