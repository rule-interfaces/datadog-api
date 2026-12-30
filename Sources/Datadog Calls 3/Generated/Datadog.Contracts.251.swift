public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct PrunedTrace: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var prunedTrace: Datadog.Path.V2.PrunedTrace { .init(contract: contract) }
}
