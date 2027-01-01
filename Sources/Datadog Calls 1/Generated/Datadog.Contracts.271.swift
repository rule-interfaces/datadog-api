public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Deployments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var deployments: Datadog.Path.V2.Deployments { .init(contract: contract) }
}

extension Datadog.Path.V2.Deployments {
    public struct Gates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Deployments {
    public var gates: Datadog.Path.V2.Deployments.Gates { .init(contract: contract) }
}
