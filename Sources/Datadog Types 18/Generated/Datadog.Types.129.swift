import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RUMMetricResponseData.TypeValue.rumMetrics)
        public let type: Datadog.RUMMetricResponseData.TypeValue
        public var attributes: Datadog.RUMMetricResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.RUMMetricResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumMetrics
        }

        private init(type: Datadog.RUMMetricResponseData.TypeValue, attributes: Datadog.RUMMetricResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.RUMMetricResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMMetricResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumMetrics = "rum_metrics"
    }
}
