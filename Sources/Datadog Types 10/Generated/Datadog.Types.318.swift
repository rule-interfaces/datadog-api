public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributorCustom: Hashable, Sendable, JSON.Coded {
        public var scoreContribution: Datadog.EntityRiskScoreContribution
        public var countedFirings: Int64?
        public var logSources: [String]?
        public var totalFirings: Int64?

        public init(scoreContribution: Datadog.EntityRiskScoreContribution, countedFirings: Int64? = nil, logSources: [String]? = nil, totalFirings: Int64? = nil) {
            self.scoreContribution = scoreContribution
            self.countedFirings = countedFirings
            self.logSources = logSources
            self.totalFirings = totalFirings
        }
    }
}
