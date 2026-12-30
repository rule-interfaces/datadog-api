public import Datadog_Calls_1
import Datadog_Contracts_7
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct Dataset: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
    }
}

extension Datadog.Path.V2 {
    public func dataset(_ datasetId: String) -> Datadog.Path.V2.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension Datadog.Path.V2.Dataset {
    public func get() async throws(Datadog.Failure) -> Datadog.DatasetResponseSingle { try await self.contract.v2.datasets.get(datasetId: self.datasetId) }

    public func replace(data: Datadog.DatasetRequest) async throws(Datadog.Failure) -> Datadog.DatasetResponseSingle {
        try await self.contract.v2.datasets.replace(datasetId: self.datasetId, DatadogContracts7.V2.Datasets.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.datasets.delete(datasetId: self.datasetId) }
}
