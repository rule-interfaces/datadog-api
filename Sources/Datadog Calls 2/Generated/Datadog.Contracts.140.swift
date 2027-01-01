public import Datadog_Calls_1

extension Datadog.Path.V2.Kubernetes.Autoscaling {
    public struct Cluster: Sendable {
        package let contract: DatadogContracts.API
        package let clusterName: String
    }
}

extension Datadog.Path.V2.Kubernetes.Autoscaling {
    public func cluster(_ clusterName: String) -> Datadog.Path.V2.Kubernetes.Autoscaling.Cluster { .init(contract: contract, clusterName: clusterName) }
}
