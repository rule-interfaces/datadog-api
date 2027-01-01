import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_13

extension Datadog.Path.V2.Cases.Projects {
    public struct Favorites: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases.Projects {
    public var favorites: Datadog.Path.V2.Cases.Projects.Favorites { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Projects.Favorites {
    public func list() async throws(Datadog.Failure) -> Datadog.ProjectFavoritesResponse { try await self.contract.v2.casesValue.projects.favorites.list() }
}
