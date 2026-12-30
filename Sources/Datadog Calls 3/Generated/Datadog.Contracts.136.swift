public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi {
    public struct Project: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: Int64
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public func project(_ projectId: Int64) -> Datadog.Path.V2.ModelLabApi.Project { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.ModelLabApi.Project {
    public func get() async throws(Datadog.Failure) -> Datadog.ModelLabProjectResponse { try await self.contract.v2.modelLabApi.projects.get(projectId: self.projectId) }
}
