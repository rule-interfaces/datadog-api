import Datadog_Contracts_5
public import Datadog_Types

extension Datadog.Path.V2.Cases.Project {
    public struct Favorites: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.Cases.Project {
    public var favorites: Datadog.Path.V2.Cases.Project.Favorites { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.Cases.Project.Favorites {
    public func create() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.projects.favorites.create(projectId: self.projectId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.projects.favorites.delete(projectId: self.projectId) }
}
