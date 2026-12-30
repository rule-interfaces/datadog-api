public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachRulesUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.SecurityAgentOutreachRuleUpdate]

        public init(rules: [Datadog.SecurityAgentOutreachRuleUpdate]) {
            self.rules = rules
        }
    }
}
