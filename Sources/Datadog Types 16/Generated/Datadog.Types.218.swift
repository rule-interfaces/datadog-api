public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsCoverageTimeseriesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var cost: Datadog.CommitmentsCoverageTimeseriesMetric
        public var hours: Datadog.CommitmentsCoverageTimeseriesMetric
        public var queryDefinition: Datadog.CommitmentsQueryDefinition?

        public init(cost: Datadog.CommitmentsCoverageTimeseriesMetric, hours: Datadog.CommitmentsCoverageTimeseriesMetric, queryDefinition: Datadog.CommitmentsQueryDefinition? = nil) {
            self.cost = cost
            self.hours = hours
            self.queryDefinition = queryDefinition
        }
    }
}
