public import Datadog_Types

extension Datadog.Path.V2.DataObservability.Monitors {
    public struct Run: Sendable {
        package let contract: DatadogContracts.API
        package let runId: String
    }
}

extension Datadog.Path.V2.DataObservability.Monitors {
    public func run(_ runId: String) -> Datadog.Path.V2.DataObservability.Monitors.Run { .init(contract: contract, runId: runId) }
}
