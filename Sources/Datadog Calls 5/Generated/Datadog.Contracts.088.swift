public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics {
    public struct Tests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics {
    public var tests: Datadog.Path.V2.Synthetics.Tests { .init(contract: contract) }
}
