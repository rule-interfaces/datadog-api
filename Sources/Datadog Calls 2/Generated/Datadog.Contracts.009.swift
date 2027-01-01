public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct ClaudeCompliance: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var claudeCompliance: Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance { .init(contract: contract) }
}
