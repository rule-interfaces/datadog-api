public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics.Downtime {
    public struct Tests: Sendable {
        package let contract: DatadogContracts.API
        package let downtimeId: String
    }
}

extension Datadog.Path.V2.Synthetics.Downtime {
    public var tests: Datadog.Path.V2.Synthetics.Downtime.Tests { .init(contract: contract, downtimeId: downtimeId) }
}
