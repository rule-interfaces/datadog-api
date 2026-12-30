public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationTotals: Hashable, Sendable, JSON.Coded {
        public var currentCostPerHour: Double
        public var recommendedCostPerHour: Double
        public var savingsPerHour: Double

        public init(currentCostPerHour: Double, recommendedCostPerHour: Double, savingsPerHour: Double) {
            self.currentCostPerHour = currentCostPerHour
            self.recommendedCostPerHour = recommendedCostPerHour
            self.savingsPerHour = savingsPerHour
        }
    }
}
