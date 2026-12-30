public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsUtilizationTimeseriesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var series: [String: [Double]]
        public var times: [Int64]
        public var meta: Datadog.CommitmentsUnusedCostMeta?
        public var queryDefinition: Datadog.CommitmentsQueryDefinition?
        public var unit: Datadog.CommitmentsUnit?

        public init(
            series: [String: [Double]],
            times: [Int64],
            meta: Datadog.CommitmentsUnusedCostMeta? = nil,
            queryDefinition: Datadog.CommitmentsQueryDefinition? = nil,
            unit: Datadog.CommitmentsUnit? = nil
        ) {
            self.series = series
            self.times = times
            self.meta = meta
            self.queryDefinition = queryDefinition
            self.unit = unit
        }
    }
}
