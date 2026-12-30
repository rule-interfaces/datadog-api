public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LogsMetricUpdateAttributes
        public let type: Datadog.LogsMetricUpdateData.TypeValue

        public init(attributes: Datadog.LogsMetricUpdateAttributes) {
            self.attributes = attributes
            self.type = .logsMetrics
        }

        private init(attributes: Datadog.LogsMetricUpdateAttributes, type: Datadog.LogsMetricUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LogsMetricUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsMetricUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsMetrics = "logs_metrics"
    }
}
