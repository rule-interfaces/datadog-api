public import Datadog_Types

extension Datadog.Path.V2.Cost.Commitments {
    public struct Savings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments {
    public var savings: Datadog.Path.V2.Cost.Commitments.Savings { .init(contract: contract) }
}
