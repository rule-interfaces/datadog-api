public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomaliesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CostAnomaliesResponseData?

        public init(data: Datadog.CostAnomaliesResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomForecastResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomForecastResponseData

        public init(data: Datadog.CustomForecastResponseData) {
            self.data = data
        }
    }
}
