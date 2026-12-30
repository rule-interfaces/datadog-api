public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToRule: Hashable, Sendable, JSON.Coded {
        public var scorecard: Datadog.RelationshipToRuleData?

        public init(scorecard: Datadog.RelationshipToRuleData? = nil) {
            self.scorecard = scorecard
        }
    }
}
