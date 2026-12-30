public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Projects: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var projects: Datadog.Path.V2.LlmObs.V1.Projects { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Projects {
    public func list(filterId: String? = nil, filterName: String? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsProjectsResponse {
        try await self.contract.v2.llmObs.v1.projects.list(
            DatadogContracts13.V2.LlmObs.V1.Projects.Request.ListQuery(filterId: filterId, filterName: filterName, pageCursor: pageCursor, pageLimit: pageLimit)
        )
    }

    public func create(data: Datadog.LLMObsProjectDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsProjectResponse {
        try await self.contract.v2.llmObs.v1.projects.create(DatadogContracts13.V2.LlmObs.V1.Projects.Request.Create(data: data)).body
    }

    public func createReply(data: Datadog.LLMObsProjectDataRequest) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsProjectResponse> {
        try await self.contract.v2.llmObs.v1.projects.create(DatadogContracts13.V2.LlmObs.V1.Projects.Request.Create(data: data))
    }
}
