public import Datadog_Types

extension Datadog.Path.V2.Cost.Commitments {
    public struct OnDemandHotSpots: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Commitments {
    public var onDemandHotSpots: Datadog.Path.V2.Cost.Commitments.OnDemandHotSpots { .init(contract: contract) }
}
