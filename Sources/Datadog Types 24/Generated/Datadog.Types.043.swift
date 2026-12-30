public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceControlData

        public init(data: Datadog.GovernanceControlData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRulesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TagRuleData]
        public var included: [Datadog.TagRuleScoreData]?

        public init(data: [Datadog.TagRuleData], included: [Datadog.TagRuleScoreData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
