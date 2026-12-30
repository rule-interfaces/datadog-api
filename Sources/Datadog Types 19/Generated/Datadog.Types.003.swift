public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SpansMetricUpdateAttributes
        public let type: Datadog.SpansMetricUpdateData.TypeValue

        public init(attributes: Datadog.SpansMetricUpdateAttributes) {
            self.attributes = attributes
            self.type = .spansMetrics
        }

        private init(attributes: Datadog.SpansMetricUpdateAttributes, type: Datadog.SpansMetricUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SpansMetricUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SpansMetricUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spansMetrics = "spans_metrics"
    }
}
