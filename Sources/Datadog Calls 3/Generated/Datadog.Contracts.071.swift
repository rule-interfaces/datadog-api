public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public struct Records: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public var records: Datadog.Path.V2.LlmObs.Project.Dataset.Records { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.Records {
    public func list(filterVersion: Int64? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsListResponse {
        try await self.contract.v2.llmObs.v1.datasets.records.list(
            projectId: self.projectId,
            datasetId: self.datasetId,
            DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.ListQuery(filterVersion: filterVersion, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }

    public func create(data: Datadog.LLMObsDatasetRecordsDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsMutationResponse {
        try await self.contract.v2.llmObs.v1.datasets.records.create(
            projectId: self.projectId,
            datasetId: self.datasetId,
            DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Create(data: data)
        ).body
    }

    public func update(data: Datadog.LLMObsDatasetRecordsUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetRecordsMutationResponse {
        try await self.contract.v2.llmObs.v1.datasets.records.update(projectId: self.projectId, datasetId: self.datasetId, DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Update(data: data))
    }

    public func createReply(data: Datadog.LLMObsDatasetRecordsDataRequest) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsDatasetRecordsMutationResponse> {
        try await self.contract.v2.llmObs.v1.datasets.records.create(projectId: self.projectId, datasetId: self.datasetId, DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Request.Create(data: data))
    }
}
