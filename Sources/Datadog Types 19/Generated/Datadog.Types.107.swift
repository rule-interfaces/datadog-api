import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SpansMetricResponseData.TypeValue.spansMetrics)
        public let type: Datadog.SpansMetricResponseData.TypeValue
        public var attributes: Datadog.SpansMetricResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.SpansMetricResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .spansMetrics
        }

        private init(type: Datadog.SpansMetricResponseData.TypeValue, attributes: Datadog.SpansMetricResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SpansMetricResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SpansMetricResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spansMetrics = "spans_metrics"
    }
}
