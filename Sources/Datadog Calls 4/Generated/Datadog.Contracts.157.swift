public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public struct AwsIdentityCenter: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public var awsIdentityCenter: Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter { .init(contract: contract) }
}
