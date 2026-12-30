public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Graph: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var graph: Datadog.Path.V1.Graph { .init(contract: contract) }
}
