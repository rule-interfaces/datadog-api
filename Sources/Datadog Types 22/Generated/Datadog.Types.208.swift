public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesetRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var rules: [Datadog.UpdateRulesetRequestDataAttributesRulesItems]
        public var lastVersion: Int64?

        public init(enabled: Bool, rules: [Datadog.UpdateRulesetRequestDataAttributesRulesItems], lastVersion: Int64? = nil) {
            self.enabled = enabled
            self.rules = rules
            self.lastVersion = lastVersion
        }
    }
}
