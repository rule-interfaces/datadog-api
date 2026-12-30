public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomaliesResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var anomalies: [Datadog.CostAnomaly]
        public var avgDailyAnomalousCost: Double
        public var totalActualCost: Double
        public var totalAnomalousCost: Double
        public var totalCount: Int64

        public init(anomalies: [Datadog.CostAnomaly], avgDailyAnomalousCost: Double, totalActualCost: Double, totalAnomalousCost: Double, totalCount: Int64) {
            self.anomalies = anomalies
            self.avgDailyAnomalousCost = avgDailyAnomalousCost
            self.totalActualCost = totalActualCost
            self.totalAnomalousCost = totalAnomalousCost
            self.totalCount = totalCount
        }
    }
}
