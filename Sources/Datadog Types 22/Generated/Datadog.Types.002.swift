public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOpenAPIResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateOpenAPIResponseData?

        public init(data: Datadog.UpdateOpenAPIResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SpansMetricResponseData]?

        public init(data: [Datadog.SpansMetricResponseData]? = nil) {
            self.data = data
        }
    }
}
