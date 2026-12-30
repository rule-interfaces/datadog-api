public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleExemptionData?

        public init(data: Datadog.TagIndexingRuleExemptionData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedConnectionResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SingleAggregatedConnectionResponseData]?

        public init(data: [Datadog.SingleAggregatedConnectionResponseData]? = nil) {
            self.data = data
        }
    }
}
