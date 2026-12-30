public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct CriticalAsset: Sendable {
        package let contract: DatadogContracts.API
        package let criticalAssetId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public func criticalAsset(_ criticalAssetId: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAsset { .init(contract: contract, criticalAssetId: criticalAssetId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAsset {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetResponse {
        try await self.contract.v2.securityMonitoring.configuration.criticalAssets.get(criticalAssetId: self.criticalAssetId)
    }

    public func update(data: Datadog.SecurityMonitoringCriticalAssetUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetResponse {
        try await self.contract.v2.securityMonitoring.configuration.criticalAssets.update(
            criticalAssetId: self.criticalAssetId,
            DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.configuration.criticalAssets.delete(criticalAssetId: self.criticalAssetId) }
}
