public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationAttributes: Hashable, Sendable, JSON.Coded {
        public var allocations: [Datadog.ClusterAutoscalingRecommendationAllocation]
        public var cloudProvider: String
        public var clusterId: String
        public var clusterName: String
        public var current: Datadog.ClusterAutoscalingRecommendationResources
        public var nodepool: String
        public var nodepoolSpec: String
        public var recommended: Datadog.ClusterAutoscalingRecommendationResources
        public var region: String
        public var zones: [String]
        public var parentNodepool: String?

        public init(
            allocations: [Datadog.ClusterAutoscalingRecommendationAllocation],
            cloudProvider: String,
            clusterId: String,
            clusterName: String,
            current: Datadog.ClusterAutoscalingRecommendationResources,
            nodepool: String,
            nodepoolSpec: String,
            recommended: Datadog.ClusterAutoscalingRecommendationResources,
            region: String,
            zones: [String],
            parentNodepool: String? = nil
        ) {
            self.allocations = allocations
            self.cloudProvider = cloudProvider
            self.clusterId = clusterId
            self.clusterName = clusterName
            self.current = current
            self.nodepool = nodepool
            self.nodepoolSpec = nodepoolSpec
            self.recommended = recommended
            self.region = region
            self.zones = zones
            self.parentNodepool = parentNodepool
        }
    }
}
