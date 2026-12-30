public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics.Tests {
    public struct Browser: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Tests {
    public var browser: Datadog.Path.V2.Synthetics.Tests.Browser { .init(contract: contract) }
}
