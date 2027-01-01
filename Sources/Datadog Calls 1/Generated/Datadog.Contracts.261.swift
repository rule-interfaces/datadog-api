public import Datadog_Types

extension Datadog.Path.V2.Dem.Journeys {
    public struct Suites: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dem.Journeys {
    public var suites: Datadog.Path.V2.Dem.Journeys.Suites { .init(contract: contract) }
}
