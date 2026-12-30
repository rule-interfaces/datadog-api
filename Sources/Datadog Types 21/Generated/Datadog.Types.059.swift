public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LogsMetricResponseData]?

        public init(data: [Datadog.LogsMetricResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsMetricResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsMetricResponseData?

        public init(data: Datadog.LogsMetricResponseData? = nil) {
            self.data = data
        }
    }
}
