public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public struct Versions: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let datasetId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset {
    public var versions: Datadog.Path.V2.LlmObs.Project.Dataset.Versions { .init(contract: contract, projectId: projectId, datasetId: datasetId) }
}

extension Datadog.Path.V2.LlmObs.Project.Dataset.Versions {
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsDatasetVersionsResponse {
        try await self.contract.v2.llmObs.v1.datasets.versions.list(projectId: self.projectId, datasetId: self.datasetId)
    }
}
