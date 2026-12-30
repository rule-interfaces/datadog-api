public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Deployments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var deployments: Datadog.Path.V2.Deployments { .init(contract: contract) }
}
