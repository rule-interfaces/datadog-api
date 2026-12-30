public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var score: Datadog.TagRuleScoreRelationship?

        public init(score: Datadog.TagRuleScoreRelationship? = nil) {
            self.score = score
        }
    }
}
