public import Datadog_Types
public import Datadog_Types_13
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts5.V2.CasesValue.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Favorites: Favorites.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ProjectFavoritesResponse
            func create(projectId: String) async throws(Datadog.Failure)
            func delete(projectId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Favorites: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Projects.Favorites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/projects/favorites"
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Favorites.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/projects"
        \.projectId
        "favorites"
    }
}

extension DatadogContracts5.V2.CasesValue.Projects.Favorites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/projects"
        \.projectId
        "favorites"
    }
}
