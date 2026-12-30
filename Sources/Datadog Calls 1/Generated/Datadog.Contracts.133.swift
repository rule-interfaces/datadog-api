public import Datadog_Types

extension Datadog.Path.V2.Ci {
    public struct Tests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci {
    public var tests: Datadog.Path.V2.Ci.Tests { .init(contract: contract) }
}
