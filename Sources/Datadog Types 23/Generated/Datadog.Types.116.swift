public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScorecardScoresResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ScorecardScoreData]?
        public var links: Datadog.ListRulesResponseLinks?
        public var meta: Datadog.ListScorecardScoresMeta?

        public init(data: [Datadog.ScorecardScoreData]? = nil, links: Datadog.ListRulesResponseLinks? = nil, meta: Datadog.ListScorecardScoresMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
