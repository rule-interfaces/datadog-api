public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct CriticalAssets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public var criticalAssets: Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets {
    public func list() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetsResponse { try await self.contract.v2.securityMonitoring.configuration.criticalAssets.list() }

    public func create(data: Datadog.SecurityMonitoringCriticalAssetCreateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetResponse {
        try await self.contract.v2.securityMonitoring.configuration.criticalAssets.create(DatadogContracts2.V2.SecurityMonitoring.Configuration.CriticalAssets.Request.Create(data: data))
    }
}
