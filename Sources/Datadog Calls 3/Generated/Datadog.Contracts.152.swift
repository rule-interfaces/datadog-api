public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public var validate: Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate {
    public func callAsFunction(data: Datadog.SecurityMonitoringIntegrationCredentialsValidateData) async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.configuration.integrationConfig.validate(
            DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.RequestValues.CallAsFunction(data: data)
        )
    }
}
