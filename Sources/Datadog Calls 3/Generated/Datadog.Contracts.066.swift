public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.Project {
    public struct Dataset: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project {
    public func dataset(_ datasetId: String) -> Datadog.Path.V2.LlmObs.Project.Dataset { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public func update(data: Datadog.LLMObsDatasetUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetResponse {
        try await self.contract.v2.llmObs.v1.datasets.update(projectId: self.projectId, datasetId: self.datasetId, DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Update(data: data))
    }

    public func batchUpdate(data: Datadog.LLMObsDatasetBatchUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsMutationResponse {
        try await self.contract.v2.llmObs.v1.datasets.batchUpdate(projectId: self.projectId, datasetId: self.datasetId, DatadogContracts13.V2.LlmObs.V1.Datasets.Request.BatchUpdate(data: data))
    }

    public func clone(data: Datadog.LLMObsDatasetCloneDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetResponse {
        try await self.contract.v2.llmObs.v1.datasets.clone(projectId: self.projectId, datasetId: self.datasetId, DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Clone(data: data))
    }

    public func restore(data: Datadog.LLMObsDatasetRestoreVersionDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.datasets.restore(projectId: self.projectId, datasetId: self.datasetId, DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Restore(data: data))
    }
}
