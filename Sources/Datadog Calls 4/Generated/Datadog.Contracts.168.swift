public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public struct Validation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public var validation: Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions.Validation { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions.Validation {
    public func create(data: Datadog.SecurityMonitoringSuppressionCreateData) async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.validation.create(
            DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Request.Create(data: data)
        )
    }
}
