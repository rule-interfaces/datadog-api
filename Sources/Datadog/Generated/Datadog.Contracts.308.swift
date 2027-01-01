public import Datadog_Calls_1

extension Datadog.Path.V1.Synthetics {
    public struct Settings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics {
    public var settings: Datadog.Path.V1.Synthetics.Settings { .init(contract: contract) }
}
