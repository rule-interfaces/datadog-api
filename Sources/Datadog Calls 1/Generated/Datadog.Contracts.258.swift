public import Datadog_Types

extension Datadog.Path.V2.DataObservability {
    public struct Monitors: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.DataObservability {
    public var monitors: Datadog.Path.V2.DataObservability.Monitors { .init(contract: contract) }
}
