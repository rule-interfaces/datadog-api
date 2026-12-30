public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskScoreModifier: Hashable, Sendable, JSON.Coded {
        public var scoreContribution: Datadog.EntityRiskScoreContribution
        public var type: String

        public init(scoreContribution: Datadog.EntityRiskScoreContribution, type: String) {
            self.scoreContribution = scoreContribution
            self.type = type
        }
    }
}
