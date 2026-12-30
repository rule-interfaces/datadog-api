public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAllTagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricAllTags?

        public init(data: Datadog.MetricAllTags? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricEstimateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricEstimate?

        public init(data: Datadog.MetricEstimate? = nil) {
            self.data = data
        }
    }
}
