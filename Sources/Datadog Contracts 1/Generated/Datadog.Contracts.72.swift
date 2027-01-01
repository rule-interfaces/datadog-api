public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var favorites: DatadogContracts1.V2.CasesValue.Projects.Favorites { get }
            var notificationRules: DatadogContracts1.V2.CasesValue.Projects.NotificationRules { get }
            var rules: DatadogContracts1.V2.CasesValue.Projects.Rules { get }
            func list() async throws(Datadog.Failure) -> Datadog.ProjectsResponse
            func create(_ request: DatadogContracts1.V2.CasesValue.Projects.Request.Create) async throws(Datadog.Failure) -> Datadog.ProjectResponse
            func get(projectId: String) async throws(Datadog.Failure) -> Datadog.ProjectResponse
            func update(projectId: String, _ request: DatadogContracts1.V2.CasesValue.Projects.Request.Update) async throws(Datadog.Failure) -> Datadog.ProjectResponse
            func delete(projectId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Projects: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/projects"
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/projects"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Projects.Request.Create.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/cases/projects/favorites")
        "api/v2/cases/projects"
        \.projectId
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cases/projects"
        \.projectId
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Projects.Request.Update.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/projects"
        \.projectId
    }
}

extension DatadogContracts1.V2.CasesValue.Projects {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProjectCreate

        public init(data: Datadog.ProjectCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProjectUpdate

        public init(data: Datadog.ProjectUpdate) {
            self.data = data
        }
    }
}
