public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationAllocation: Hashable, Sendable, JSON.Coded {
        public var capacityType: String
        public var costPerHour: Double
        public var instanceType: String
        public var nodeCount: Int64
        public var alternateInstanceTypes: [Datadog.ClusterAutoscalingRecommendationAlternateInstanceType]?
        public var performanceAdjustedCostPerHour: Double?

        public init(
            capacityType: String,
            costPerHour: Double,
            instanceType: String,
            nodeCount: Int64,
            alternateInstanceTypes: [Datadog.ClusterAutoscalingRecommendationAlternateInstanceType]? = nil,
            performanceAdjustedCostPerHour: Double? = nil
        ) {
            self.capacityType = capacityType
            self.costPerHour = costPerHour
            self.instanceType = instanceType
            self.nodeCount = nodeCount
            self.alternateInstanceTypes = alternateInstanceTypes
            self.performanceAdjustedCostPerHour = performanceAdjustedCostPerHour
        }
    }
}
