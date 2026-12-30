public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incident.Relationships {
    public struct Todo: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
        package let todoId: String
    }
}

extension Datadog.Path.V2.Incident.Relationships {
    public func todo(_ todoId: String) -> Datadog.Path.V2.Incident.Relationships.Todo { .init(contract: contract, incidentId: incidentId, todoId: todoId) }
}

extension Datadog.Path.V2.Incident.Relationships.Todo {
    public func get() async throws(Datadog.Failure) -> Datadog.IncidentTodoResponse { try await self.contract.v2.incidents.relationships.todos.get(incidentId: self.incidentId, todoId: self.todoId) }

    public func update(data: Datadog.IncidentTodoPatchData) async throws(Datadog.Failure) -> Datadog.IncidentTodoResponse {
        try await self.contract.v2.incidents.relationships.todos.update(
            incidentId: self.incidentId,
            todoId: self.todoId,
            DatadogContracts10.V2.Incidents.Relationships.Todos.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.relationships.todos.delete(incidentId: self.incidentId, todoId: self.todoId) }
}
