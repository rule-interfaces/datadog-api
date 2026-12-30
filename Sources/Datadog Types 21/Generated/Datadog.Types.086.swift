public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMMetricResponseData]?

        public init(data: [Datadog.RUMMetricResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMMetricResponseData?

        public init(data: Datadog.RUMMetricResponseData? = nil) {
            self.data = data
        }
    }
}
