public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.Project.Dataset.DraftState {
    public struct Lock: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.DraftState {
    public var lock: Datadog.Path.V2.LlmObs.Project.Dataset.DraftState.Lock { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.DraftState.Lock {
    public func update() async throws(Datadog.Failure) -> Datadog.LLMObsDatasetDraftStateResponse {
        try await self.contract.v2.llmObs.v1.datasets.draftState.lock.update(projectId: self.projectId, datasetId: self.datasetId)
    }
}
