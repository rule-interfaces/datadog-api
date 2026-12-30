public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalMetricsConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.HistoricalMetricsConfigurationData?

        public init(data: Datadog.HistoricalMetricsConfigurationData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeviceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetDeviceData?

        public init(data: Datadog.GetDeviceData? = nil) {
            self.data = data
        }
    }
}
