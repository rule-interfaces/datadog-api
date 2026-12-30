public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct Suppression: Sendable {
        package let contract: DatadogContracts.API
        package let suppressionId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public func suppression(_ suppressionId: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.Suppression { .init(contract: contract, suppressionId: suppressionId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppression {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.get(suppressionId: self.suppressionId)
    }

    public func update(data: Datadog.SecurityMonitoringSuppressionUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.update(
            suppressionId: self.suppressionId,
            DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.configuration.suppressions.delete(suppressionId: self.suppressionId) }
}
