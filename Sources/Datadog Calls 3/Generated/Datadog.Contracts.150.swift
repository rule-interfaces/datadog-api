public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public struct EntraId: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public var entraId: Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId { .init(contract: contract) }
}
