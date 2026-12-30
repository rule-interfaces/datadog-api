public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SastRulesetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SastRulesetData]

        public init(data: [Datadog.SastRulesetData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomRuleResponseData

        public init(data: Datadog.CustomRuleResponseData) {
            self.data = data
        }
    }
}
