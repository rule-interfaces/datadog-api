public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMMetricUpdateAttributes
        public let type: Datadog.RUMMetricUpdateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.RUMMetricUpdateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumMetrics
        }

        private init(attributes: Datadog.RUMMetricUpdateAttributes, type: Datadog.RUMMetricUpdateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RUMMetricUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMMetricUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumMetrics = "rum_metrics"
    }
}
