public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Experiments: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var experiments: Datadog.Path.V2.LlmObs.V1.Experiments { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Experiments {
    public func list(
        filterProjectId: String? = nil,
        filterDatasetId: String? = nil,
        filterId: String? = nil,
        filterName: String? = nil,
        filterExperiment: String? = nil,
        filterMetadata: String? = nil,
        filterParentExperimentId: String? = nil,
        filterIsDeleted: Bool? = nil,
        includeUserData: Bool? = nil,
        includeDatasetNames: Bool? = nil,
        pageCursor: String? = nil,
        pageLimit: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentsResponse {
        try await self.contract.v2.llmObs.v1.experiments.list(
            DatadogContracts13.V2.LlmObs.V1.Experiments.Request.ListQuery(
                filterProjectId: filterProjectId,
                filterDatasetId: filterDatasetId,
                filterId: filterId,
                filterName: filterName,
                filterExperiment: filterExperiment,
                filterMetadata: filterMetadata,
                filterParentExperimentId: filterParentExperimentId,
                filterIsDeleted: filterIsDeleted,
                includeUserData: includeUserData,
                includeDatasetNames: includeDatasetNames,
                pageCursor: pageCursor,
                pageLimit: pageLimit
            )
        )
    }

    public func create(data: Datadog.LLMObsExperimentDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentResponse {
        try await self.contract.v2.llmObs.v1.experiments.create(DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Create(data: data)).body
    }

    public func createReply(data: Datadog.LLMObsExperimentDataRequest) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsExperimentResponse> {
        try await self.contract.v2.llmObs.v1.experiments.create(DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Create(data: data))
    }
}
