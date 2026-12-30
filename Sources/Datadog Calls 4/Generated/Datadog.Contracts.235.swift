public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public struct VersionStep: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
        package let version: Int64
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public func version(_ version: Int64) -> Datadog.Path.V2.SecurityMonitoring.Dataset.VersionStep { .init(contract: contract, datasetId: datasetId, version: version) }
}

extension Datadog.Path.V2.SecurityMonitoring.Dataset.VersionStep {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetResponse {
        try await self.contract.v2.securityMonitoring.datasets.version.get(datasetId: self.datasetId, version: self.version)
    }
}
