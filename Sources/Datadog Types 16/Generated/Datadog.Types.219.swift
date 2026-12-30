public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsSavingsTimeseriesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var actualCost: Datadog.CommitmentsTimeseriesMetric
        public var effectiveSavingsRate: Datadog.CommitmentsTimeseriesMetric
        public var onDemandEquivalentCost: Datadog.CommitmentsTimeseriesMetric
        public var realizedSavings: Datadog.CommitmentsTimeseriesMetric
        public var meta: Datadog.CommitmentsUnusedCostMeta?
        public var queryDefinition: Datadog.CommitmentsQueryDefinition?

        public init(
            actualCost: Datadog.CommitmentsTimeseriesMetric,
            effectiveSavingsRate: Datadog.CommitmentsTimeseriesMetric,
            onDemandEquivalentCost: Datadog.CommitmentsTimeseriesMetric,
            realizedSavings: Datadog.CommitmentsTimeseriesMetric,
            meta: Datadog.CommitmentsUnusedCostMeta? = nil,
            queryDefinition: Datadog.CommitmentsQueryDefinition? = nil
        ) {
            self.actualCost = actualCost
            self.effectiveSavingsRate = effectiveSavingsRate
            self.onDemandEquivalentCost = onDemandEquivalentCost
            self.realizedSavings = realizedSavings
            self.meta = meta
            self.queryDefinition = queryDefinition
        }
    }
}
