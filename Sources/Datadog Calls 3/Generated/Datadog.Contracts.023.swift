public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.V1.Projects {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Projects {
    public var delete: Datadog.Path.V2.LlmObs.V1.Projects.Delete { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Projects.Delete {
    public func callAsFunction(data: Datadog.LLMObsDeleteProjectsDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.projects.delete(DatadogContracts13.V2.LlmObs.V1.Projects.Delete.RequestValues.CallAsFunction(data: data))
    }
}
