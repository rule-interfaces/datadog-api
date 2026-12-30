public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_22

extension Datadog.Path.V2.Kubernetes.Autoscaling.Cluster.Recommendations {
    public struct Periodic: Sendable {
        package let contract: DatadogContracts.API
        package let clusterName: String
    }
}

extension Datadog.Path.V2.Kubernetes.Autoscaling.Cluster.Recommendations {
    public var periodic: Datadog.Path.V2.Kubernetes.Autoscaling.Cluster.Recommendations.Periodic { .init(contract: contract, clusterName: clusterName) }
}

extension Datadog.Path.V2.Kubernetes.Autoscaling.Cluster.Recommendations.Periodic {
    public func list(filterClusterId: String? = nil) async throws(Datadog.Failure) -> Datadog.ClusterAutoscalingRecommendationsResponse {
        try await self.contract.v2.kubernetes.autoscaling.clusters.recommendations.periodic.list(
            clusterName: self.clusterName,
            DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.Request.ListQuery(filterClusterId: filterClusterId)
        )
    }
}
