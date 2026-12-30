public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamsOwnershipRuleResponseData]

        public init(data: [Datadog.TeamsOwnershipRuleResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedWaterfallResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AggregatedWaterfallResponseData

        public init(data: Datadog.AggregatedWaterfallResponseData) {
            self.data = data
        }
    }
}
