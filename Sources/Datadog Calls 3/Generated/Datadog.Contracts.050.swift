public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Project: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func project(_ projectId: String) -> Datadog.Path.V2.LlmObs.V1.Project { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.LlmObs.V1.Project {
    public func update(data: Datadog.LLMObsProjectUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsProjectResponse {
        try await self.contract.v2.llmObs.v1.projects.update(projectId: self.projectId, DatadogContracts13.V2.LlmObs.V1.Projects.Request.Update(data: data))
    }
}
