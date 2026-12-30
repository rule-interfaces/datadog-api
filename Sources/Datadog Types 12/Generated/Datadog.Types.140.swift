public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleAttributesCreate: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.MuteRuleAction
        public var name: String
        public var rule: Datadog.AutomationRuleScope
        public var enabled: Bool?

        public init(action: Datadog.MuteRuleAction, name: String, rule: Datadog.AutomationRuleScope, enabled: Bool? = nil) {
            self.action = action
            self.name = name
            self.rule = rule
            self.enabled = enabled
        }
    }
}
