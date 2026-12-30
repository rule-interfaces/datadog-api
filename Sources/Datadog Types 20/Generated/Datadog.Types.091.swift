public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DerivedMetricCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DerivedMetricAttributes
        public var id: String
        public let type: Datadog.DerivedMetricCreateData.TypeValue

        public init(attributes: Datadog.DerivedMetricAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .derivedMetrics
        }

        private init(attributes: Datadog.DerivedMetricAttributes, id: String, type: Datadog.DerivedMetricCreateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DerivedMetricCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DerivedMetricCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case derivedMetrics = "derived_metrics"
    }
}
