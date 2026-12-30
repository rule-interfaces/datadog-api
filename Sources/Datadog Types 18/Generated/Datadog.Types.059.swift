public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMMetricCreateAttributes
        public var id: String
        public let type: Datadog.RUMMetricCreateData.TypeValue

        public init(attributes: Datadog.RUMMetricCreateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumMetrics
        }

        private init(attributes: Datadog.RUMMetricCreateAttributes, id: String, type: Datadog.RUMMetricCreateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMMetricCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMMetricCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumMetrics = "rum_metrics"
    }
}
