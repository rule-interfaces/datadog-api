import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2 {
    public struct ActionsDatastores: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var actionsDatastores: Datadog.Path.V2.ActionsDatastores { .init(contract: contract) }
}

extension Datadog.Path.V2.ActionsDatastores {
    public func list() async throws(Datadog.Failure) -> Datadog.DatastoreArray { try await self.contract.v2.actionsDatastores.list() }

    public func create(data: Datadog.CreateAppsDatastoreRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CreateAppsDatastoreResponse {
        try await self.contract.v2.actionsDatastores.create(DatadogContracts3.V2.ActionsDatastores.Request.Create(data: data))
    }
}
