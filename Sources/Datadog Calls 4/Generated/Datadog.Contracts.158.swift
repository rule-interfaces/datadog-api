public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter {
    public struct AwsAccounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter {
    public var awsAccounts: Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsResponse {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.awsIdentityCenter.awsAccounts.get()
    }
}
