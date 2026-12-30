public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRulesetRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.CreateRulesetRequestDataAttributesRulesItems]
        public var enabled: Bool?

        public init(rules: [Datadog.CreateRulesetRequestDataAttributesRulesItems], enabled: Bool? = nil) {
            self.rules = rules
            self.enabled = enabled
        }
    }
}
