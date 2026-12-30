public import Datadog_Types

extension Datadog.Path.V2 {
    public struct AgentlessScanning: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var agentlessScanning: Datadog.Path.V2.AgentlessScanning { .init(contract: contract) }
}
