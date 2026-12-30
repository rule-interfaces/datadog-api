public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRulesetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiCustomRulesetResponseData]

        public init(data: [Datadog.AiCustomRulesetResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRulesetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiCustomRulesetResponseData

        public init(data: Datadog.AiCustomRulesetResponseData) {
            self.data = data
        }
    }
}
