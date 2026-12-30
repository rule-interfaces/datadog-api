public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalMetricsConfigurationCreateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.HistoricalMetricsConfigurationCreateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .historicalMetricsConfigurations
        }

        private init(id: String, type: Datadog.HistoricalMetricsConfigurationCreateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.HistoricalMetricsConfigurationCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HistoricalMetricsConfigurationCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case historicalMetricsConfigurations = "historical_metrics_configurations"
    }
}
