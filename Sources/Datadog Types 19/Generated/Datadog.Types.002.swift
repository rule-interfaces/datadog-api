public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SpansMetricCreateAttributes
        public var id: String
        public let type: Datadog.SpansMetricCreateData.TypeValue

        public init(attributes: Datadog.SpansMetricCreateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .spansMetrics
        }

        private init(attributes: Datadog.SpansMetricCreateAttributes, id: String, type: Datadog.SpansMetricCreateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SpansMetricCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SpansMetricCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spansMetrics = "spans_metrics"
    }
}
