public import Datadog_Types

extension Datadog.Path.V2.Dem.Journeys {
    public struct Variants: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem.Journeys {
    public var variants: Datadog.Path.V2.Dem.Journeys.Variants { .init(contract: contract) }
}
