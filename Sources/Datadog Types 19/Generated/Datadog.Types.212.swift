public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleOutcomeRelationships: Hashable, Sendable, JSON.Coded {
        public var rule: Datadog.RelationshipToOutcome?

        public init(rule: Datadog.RelationshipToOutcome? = nil) {
            self.rule = rule
        }
    }
}
