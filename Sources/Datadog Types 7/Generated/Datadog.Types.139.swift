public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachRuleUpdate: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool
        public var ruleId: String

        public init(isEnabled: Bool, ruleId: String) {
            self.isEnabled = isEnabled
            self.ruleId = ruleId
        }
    }
}
