import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2.Cases {
    public struct Project: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.Cases {
    public func project(_ projectId: String) -> Datadog.Path.V2.Cases.Project { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.Cases.Project {
    public func get() async throws(Datadog.Failure) -> Datadog.ProjectResponse { try await self.contract.v2.casesValue.projects.get(projectId: self.projectId) }

    public func update(data: Datadog.ProjectUpdate) async throws(Datadog.Failure) -> Datadog.ProjectResponse {
        try await self.contract.v2.casesValue.projects.update(projectId: self.projectId, DatadogContracts1.V2.CasesValue.Projects.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.projects.delete(projectId: self.projectId) }
}
