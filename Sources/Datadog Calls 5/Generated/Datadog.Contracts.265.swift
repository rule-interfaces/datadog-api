public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incident.Relationships {
    public struct Todos: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident.Relationships {
    public var todos: Datadog.Path.V2.Incident.Relationships.Todos { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Relationships.Todos {
    public func list() async throws(Datadog.Failure) -> Datadog.IncidentTodoListResponse { try await self.contract.v2.incidents.relationships.todos.list(incidentId: self.incidentId) }

    public func create(data: Datadog.IncidentTodoCreateData) async throws(Datadog.Failure) -> Datadog.IncidentTodoResponse {
        try await self.contract.v2.incidents.relationships.todos.create(incidentId: self.incidentId, DatadogContracts10.V2.Incidents.Relationships.Todos.Request.Create(data: data))
    }
}
