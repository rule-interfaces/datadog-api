import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalMetricsConfigurationData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.HistoricalMetricsConfigurationData.TypeValue.historicalMetricsConfigurations)
        public let type: Datadog.HistoricalMetricsConfigurationData.TypeValue
        public var attributes: Datadog.HistoricalMetricsConfigurationAttributes?
        public var id: String?

        public init(attributes: Datadog.HistoricalMetricsConfigurationAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .historicalMetricsConfigurations
        }

        private init(type: Datadog.HistoricalMetricsConfigurationData.TypeValue, attributes: Datadog.HistoricalMetricsConfigurationAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.HistoricalMetricsConfigurationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HistoricalMetricsConfigurationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case historicalMetricsConfigurations = "historical_metrics_configurations"
    }
}
