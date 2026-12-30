import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_13

extension Datadog.Path.V2.Cases {
    public struct Projects: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var projects: Datadog.Path.V2.Cases.Projects { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Projects {
    public func list() async throws(Datadog.Failure) -> Datadog.ProjectsResponse { try await self.contract.v2.casesValue.projects.list() }

    public func create(data: Datadog.ProjectCreate) async throws(Datadog.Failure) -> Datadog.ProjectResponse {
        try await self.contract.v2.casesValue.projects.create(DatadogContracts5.V2.CasesValue.Projects.Request.Create(data: data))
    }
}
