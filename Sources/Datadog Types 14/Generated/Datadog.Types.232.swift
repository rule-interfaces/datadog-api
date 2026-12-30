public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScorecardScoreRelationshipItem: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScorecardScoreRelationshipData?

        public init(data: Datadog.ScorecardScoreRelationshipData? = nil) {
            self.data = data
        }
    }
}
