public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedLongTasksResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AggregatedLongTasksResponseData

        public init(data: Datadog.AggregatedLongTasksResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributorsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EntityRiskContributorsData

        public init(data: Datadog.EntityRiskContributorsData) {
            self.data = data
        }
    }
}
