public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Monitor: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var monitor: Datadog.Path.V2.Monitor { .init(contract: contract) }
}
