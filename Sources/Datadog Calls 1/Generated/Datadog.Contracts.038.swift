public import Datadog_Types

extension Datadog.Path.V2.AgentlessScanning {
    public struct Ondemand: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AgentlessScanning {
    public var ondemand: Datadog.Path.V2.AgentlessScanning.Ondemand { .init(contract: contract) }
}
