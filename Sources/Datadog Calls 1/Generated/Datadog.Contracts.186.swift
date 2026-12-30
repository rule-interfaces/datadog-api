public import Datadog_Types

extension Datadog.Path.V2.Cost.Commitments {
    public struct Utilization: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments {
    public var utilization: Datadog.Path.V2.Cost.Commitments.Utilization { .init(contract: contract) }
}
