public import Datadog_Calls_1

extension Datadog.Path.V2.Kubernetes.Autoscaling.Cluster {
    public struct Recommendations: Sendable {
        package let contract: DatadogContracts.API
        package let clusterName: String
    }
}

extension Datadog.Path.V2.Kubernetes.Autoscaling.Cluster {
    public var recommendations: Datadog.Path.V2.Kubernetes.Autoscaling.Cluster.Recommendations { .init(contract: contract, clusterName: clusterName) }
}
