public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricMetadataData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricMetadataAttributes
        public var id: String
        public let type: Datadog.MetricMetadataData.TypeValue

        public init(attributes: Datadog.MetricMetadataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricMetadata
        }

        private init(attributes: Datadog.MetricMetadataAttributes, id: String, type: Datadog.MetricMetadataData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricMetadataData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricMetadataData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricMetadata = "metric_metadata"
    }
}
