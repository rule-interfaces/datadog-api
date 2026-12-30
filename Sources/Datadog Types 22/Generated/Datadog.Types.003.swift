public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SpansMetricResponseData?

        public init(data: Datadog.SpansMetricResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RetentionFilterAll]

        public init(data: [Datadog.RetentionFilterAll]) {
            self.data = data
        }
    }
}
