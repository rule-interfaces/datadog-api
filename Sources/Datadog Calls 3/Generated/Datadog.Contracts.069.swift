public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.Project.Dataset.DraftState {
    public struct Unlock: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.DraftState {
    public var unlock: Datadog.Path.V2.LlmObs.Project.Dataset.DraftState.Unlock { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.DraftState.Unlock {
    public func update() async throws(Datadog.Failure) { try await self.contract.v2.llmObs.v1.datasets.draftState.unlock.update(projectId: self.projectId, datasetId: self.datasetId) }
}
