public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationAlternateInstanceType: Hashable, Sendable, JSON.Coded {
        public var costPerHour: Double
        public var instanceType: String
        public var performanceAdjustedCostPerHour: Double?

        public init(costPerHour: Double, instanceType: String, performanceAdjustedCostPerHour: Double? = nil) {
            self.costPerHour = costPerHour
            self.instanceType = instanceType
            self.performanceAdjustedCostPerHour = performanceAdjustedCostPerHour
        }
    }
}
