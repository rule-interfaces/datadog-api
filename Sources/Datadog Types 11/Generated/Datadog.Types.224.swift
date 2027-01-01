public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightPercentageQuery: Hashable, Sendable, JSON.Coded {
        public var denominatorQuery: Datadog.GovernanceInsightMetricQuery
        public var numeratorQuery: Datadog.GovernanceInsightMetricQuery

        public init(denominatorQuery: Datadog.GovernanceInsightMetricQuery, numeratorQuery: Datadog.GovernanceInsightMetricQuery) {
            self.denominatorQuery = denominatorQuery
            self.numeratorQuery = numeratorQuery
        }
    }
}
