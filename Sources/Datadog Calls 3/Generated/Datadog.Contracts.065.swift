public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.Project.Datasets {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.LlmObs.Project.Datasets {
    public var delete: Datadog.Path.V2.LlmObs.Project.Datasets.Delete { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.LlmObs.Project.Datasets.Delete {
    public func callAsFunction(data: Datadog.LLMObsDeleteDatasetsDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.datasets.delete(projectId: self.projectId, DatadogContracts13.V2.LlmObs.V1.Datasets.Delete.RequestValues.CallAsFunction(data: data))
    }
}
