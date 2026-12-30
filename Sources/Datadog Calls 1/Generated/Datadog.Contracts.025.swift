import Datadog_Contracts_3
public import Datadog_Types

extension Datadog.Path.V2.Actions {
    public struct Connection: Sendable {
        package let contract: DatadogContracts.API
        package let connectionId: String
    }
}

extension Datadog.Path.V2.Actions {
    public func connection(_ connectionId: String) -> Datadog.Path.V2.Actions.Connection { .init(contract: contract, connectionId: connectionId) }
}

extension Datadog.Path.V2.Actions.Connection {
    public func get() async throws(Datadog.Failure) -> Datadog.GetActionConnectionResponse { try await self.contract.v2.actions.connections.get(connectionId: self.connectionId) }

    public func update(data: Datadog.ActionConnectionDataUpdate) async throws(Datadog.Failure) -> Datadog.UpdateActionConnectionResponse {
        try await self.contract.v2.actions.connections.update(connectionId: self.connectionId, DatadogContracts3.V2.Actions.Connections.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.actions.connections.delete(connectionId: self.connectionId) }
}
