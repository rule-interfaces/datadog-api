public import Datadog_Types

extension Datadog.Path.V2.Cost {
    public struct Commitments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var commitments: Datadog.Path.V2.Cost.Commitments { .init(contract: contract) }
}
