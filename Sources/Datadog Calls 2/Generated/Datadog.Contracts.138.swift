public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Kubernetes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var kubernetes: Datadog.Path.V2.Kubernetes { .init(contract: contract) }
}

extension Datadog.Path.V2.Kubernetes {
    public struct Autoscaling: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Kubernetes {
    public var autoscaling: Datadog.Path.V2.Kubernetes.Autoscaling { .init(contract: contract) }
}
