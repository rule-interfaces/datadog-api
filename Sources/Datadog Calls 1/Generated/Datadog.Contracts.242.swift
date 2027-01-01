public import Datadog_Types

extension Datadog.Path.V2.DataObservability.Monitors {
    public struct Runs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.DataObservability.Monitors {
    public var runs: Datadog.Path.V2.DataObservability.Monitors.Runs { .init(contract: contract) }
}
