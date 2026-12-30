public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributorsCustom: Hashable, Sendable, JSON.Coded {
        public var contributors: [Datadog.EntityRiskContributor]
        public var statsByType: [Datadog.EntityRiskContributorTypeStats]
        public var scoreModifiers: [Datadog.EntityRiskScoreModifier]?

        public init(contributors: [Datadog.EntityRiskContributor], statsByType: [Datadog.EntityRiskContributorTypeStats], scoreModifiers: [Datadog.EntityRiskScoreModifier]? = nil) {
            self.contributors = contributors
            self.statsByType = statsByType
            self.scoreModifiers = scoreModifiers
        }
    }
}
