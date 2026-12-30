public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LogsMetricCreateAttributes
        public var id: String
        public let type: Datadog.LogsMetricCreateData.TypeValue

        public init(attributes: Datadog.LogsMetricCreateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .logsMetrics
        }

        private init(attributes: Datadog.LogsMetricCreateAttributes, id: String, type: Datadog.LogsMetricCreateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LogsMetricCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsMetricCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsMetrics = "logs_metrics"
    }
}
