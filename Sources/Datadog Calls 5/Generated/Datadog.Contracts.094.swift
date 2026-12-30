public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics.Tests {
    public struct Fast: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Tests {
    public var fast: Datadog.Path.V2.Synthetics.Tests.Fast { .init(contract: contract) }
}
