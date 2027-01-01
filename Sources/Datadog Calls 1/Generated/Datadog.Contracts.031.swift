public import Datadog_Types

extension Datadog.Path.V2 {
    public struct AgentlessScanning: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var agentlessScanning: Datadog.Path.V2.AgentlessScanning { .init(contract: contract) }
}

extension Datadog.Path.V2.AgentlessScanning {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AgentlessScanning {
    public var accounts: Datadog.Path.V2.AgentlessScanning.Accounts { .init(contract: contract) }
}
