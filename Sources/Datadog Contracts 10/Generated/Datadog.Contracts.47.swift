public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Todos: Todos.Interface, Sendable {
        public protocol Interface {
            func list(incidentId: String) async throws(Datadog.Failure) -> Datadog.IncidentTodoListResponse
            func create(incidentId: String, _ request: DatadogContracts10.V2.Incidents.Relationships.Todos.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentTodoResponse
            func get(incidentId: String, todoId: String) async throws(Datadog.Failure) -> Datadog.IncidentTodoResponse
            func update(incidentId: String, todoId: String, _ request: DatadogContracts10.V2.Incidents.Relationships.Todos.Request.Update) async throws(Datadog.Failure) -> Datadog.IncidentTodoResponse
            func delete(incidentId: String, todoId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "relationships/todos"
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "relationships/todos"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Relationships.Todos.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "relationships/todos"
        \.todoId
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents"
        \.incidentId
        "relationships/todos"
        \.todoId
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Relationships.Todos.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents"
        \.incidentId
        "relationships/todos"
        \.todoId
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTodoCreateData

        public init(data: Datadog.IncidentTodoCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Relationships.Todos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTodoPatchData

        public init(data: Datadog.IncidentTodoPatchData) {
            self.data = data
        }
    }
}
