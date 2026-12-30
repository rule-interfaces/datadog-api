import Datadog_Contracts_3
public import Datadog_Types

extension Datadog.Path.V2.Actions {
    public struct Connections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Actions {
    public var connections: Datadog.Path.V2.Actions.Connections { .init(contract: contract) }
}

extension Datadog.Path.V2.Actions.Connections {
    public func create(data: Datadog.ActionConnectionData) async throws(Datadog.Failure) -> Datadog.CreateActionConnectionResponse {
        try await self.contract.v2.actions.connections.create(DatadogContracts3.V2.Actions.Connections.Request.Create(data: data))
    }
}
