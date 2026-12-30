public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Cost: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var cost: Datadog.Path.V2.Cost { .init(contract: contract) }
}
