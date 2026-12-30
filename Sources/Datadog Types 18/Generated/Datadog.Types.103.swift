import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.LogsMetricResponseData.TypeValue.logsMetrics)
        public let type: Datadog.LogsMetricResponseData.TypeValue
        public var attributes: Datadog.LogsMetricResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.LogsMetricResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .logsMetrics
        }

        private init(type: Datadog.LogsMetricResponseData.TypeValue, attributes: Datadog.LogsMetricResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.LogsMetricResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsMetricResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsMetrics = "logs_metrics"
    }
}
