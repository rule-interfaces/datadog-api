public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScorecardScoreRelationships: Hashable, Sendable, JSON.Coded {
        public var entity: Datadog.ScorecardScoreRelationshipItem?
        public var rule: Datadog.ScorecardScoreRelationshipItem?
        public var scorecard: Datadog.ScorecardScoreRelationshipItem?
        public var service: Datadog.ScorecardScoreRelationshipItem?
        public var team: Datadog.ScorecardScoreRelationshipItem?

        public init(
            entity: Datadog.ScorecardScoreRelationshipItem? = nil,
            rule: Datadog.ScorecardScoreRelationshipItem? = nil,
            scorecard: Datadog.ScorecardScoreRelationshipItem? = nil,
            service: Datadog.ScorecardScoreRelationshipItem? = nil,
            team: Datadog.ScorecardScoreRelationshipItem? = nil
        ) {
            self.entity = entity
            self.rule = rule
            self.scorecard = scorecard
            self.service = service
            self.team = team
        }
    }
}
