public import Datadog_Types

extension Datadog.Path.V2.Dem.Journeys.Inferred {
    public struct Ignored: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem.Journeys.Inferred {
    public var ignored: Datadog.Path.V2.Dem.Journeys.Inferred.Ignored { .init(contract: contract) }
}
