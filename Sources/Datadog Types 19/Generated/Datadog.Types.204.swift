public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesDataRelationships: Hashable, Sendable, JSON.Coded {
        public var rules: Datadog.TeamRoutingRulesDataRelationshipsRules?

        public init(rules: Datadog.TeamRoutingRulesDataRelationshipsRules? = nil) {
            self.rules = rules
        }
    }
}
