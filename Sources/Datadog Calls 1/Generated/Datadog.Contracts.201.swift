public import Datadog_Types

extension Datadog.Path.V2 {
    public struct CostByTag: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var costByTag: Datadog.Path.V2.CostByTag { .init(contract: contract) }
}
