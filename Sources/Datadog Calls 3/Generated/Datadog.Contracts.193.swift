public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct SecurityAgent: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var securityAgent: Datadog.Path.V2.SecurityMonitoring.SecurityAgent { .init(contract: contract) }
}
