public import Datadog_Calls_1

extension Datadog.Path.V1.Synthetics {
    public struct Ci: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics {
    public var ci: Datadog.Path.V1.Synthetics.Ci { .init(contract: contract) }
}
