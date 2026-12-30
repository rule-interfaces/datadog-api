public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity {
    public struct AgentEvents: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity {
    public var agentEvents: Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents { .init(contract: contract) }
}
