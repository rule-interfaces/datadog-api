public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationResources: Hashable, Sendable, JSON.Coded {
        public var costPerHour: Double
        public var cpuMillicores: Int64
        public var cpuUsagePercent: Double
        public var idleCostPerHour: Double
        public var memoryBytes: Int64
        public var memoryUsagePercent: Double

        public init(costPerHour: Double, cpuMillicores: Int64, cpuUsagePercent: Double, idleCostPerHour: Double, memoryBytes: Int64, memoryUsagePercent: Double) {
            self.costPerHour = costPerHour
            self.cpuMillicores = cpuMillicores
            self.cpuUsagePercent = cpuUsagePercent
            self.idleCostPerHour = idleCostPerHour
            self.memoryBytes = memoryBytes
            self.memoryUsagePercent = memoryUsagePercent
        }
    }
}
