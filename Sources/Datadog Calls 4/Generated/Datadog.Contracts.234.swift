public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public struct VersionHistory: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public var versionHistory: Datadog.Path.V2.SecurityMonitoring.Dataset.VersionHistory { .init(contract: contract, datasetId: datasetId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Dataset.VersionHistory {
    public func get(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetVersionHistoryResponse {
        try await self.contract.v2.securityMonitoring.datasets.versionHistory.get(
            datasetId: self.datasetId,
            DatadogContracts2.V2.SecurityMonitoring.Datasets.VersionHistory.Request.GetQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }
}
