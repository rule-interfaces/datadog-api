public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.LlmObs.Project {
    public struct Datasets: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project {
    public var datasets: Datadog.Path.V2.LlmObs.Project.Datasets { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.LlmObs.Project.Datasets {
    public func list(filterName: String? = nil, filterId: String? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetsResponse {
        try await self.contract.v2.llmObs.v1.datasets.list(
            projectId: self.projectId,
            DatadogContracts13.V2.LlmObs.V1.Datasets.Request.ListQuery(filterName: filterName, filterId: filterId, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }

    public func create(data: Datadog.LLMObsDatasetDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDatasetResponse {
        try await self.contract.v2.llmObs.v1.datasets.create(projectId: self.projectId, DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Create(data: data)).body
    }

    public func createReply(data: Datadog.LLMObsDatasetDataRequest) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsDatasetResponse> {
        try await self.contract.v2.llmObs.v1.datasets.create(projectId: self.projectId, DatadogContracts13.V2.LlmObs.V1.Datasets.Request.Create(data: data))
    }
}
