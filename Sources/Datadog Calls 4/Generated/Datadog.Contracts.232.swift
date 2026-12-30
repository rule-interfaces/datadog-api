public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Dataset: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func dataset(_ datasetId: String) -> Datadog.Path.V2.SecurityMonitoring.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetResponse { try await self.contract.v2.securityMonitoring.datasets.get(datasetId: self.datasetId) }

    public func update(data: Datadog.SecurityMonitoringDatasetUpdateData) async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.datasets.update(datasetId: self.datasetId, DatadogContracts2.V2.SecurityMonitoring.Datasets.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.datasets.delete(datasetId: self.datasetId) }
}
