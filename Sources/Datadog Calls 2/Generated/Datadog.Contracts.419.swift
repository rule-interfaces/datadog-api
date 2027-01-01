public import Datadog_Calls_1

extension Datadog.Path.V2.Replay {
    public struct Heatmap: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Replay {
    public var heatmap: Datadog.Path.V2.Replay.Heatmap { .init(contract: contract) }
}
