public import Datadog_Calls_1

extension Datadog.Path.V2.Kubernetes.Autoscaling {
    public struct Clusters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Kubernetes.Autoscaling {
    public var clusters: Datadog.Path.V2.Kubernetes.Autoscaling.Clusters { .init(contract: contract) }
}
