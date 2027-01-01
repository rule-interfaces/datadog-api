public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_15
public import Datadog_Types_16

extension Datadog.Path.V2 {
    public struct ActionsDatastore: Sendable {
        package let contract: DatadogContracts.API
        package let datastoreId: String
    }
}

extension Datadog.Path.V2 {
    public func actionsDatastore(_ datastoreId: String) -> Datadog.Path.V2.ActionsDatastore { .init(contract: contract, datastoreId: datastoreId) }
}

extension Datadog.Path.V2.ActionsDatastore {
    public func get() async throws(Datadog.Failure) -> Datadog.Datastore { try await self.contract.v2.actionsDatastores.get(datastoreId: self.datastoreId) }

    public func update(data: Datadog.UpdateAppsDatastoreRequestData? = nil) async throws(Datadog.Failure) -> Datadog.Datastore {
        try await self.contract.v2.actionsDatastores.update(datastoreId: self.datastoreId, DatadogContracts1.V2.ActionsDatastores.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.actionsDatastores.delete(datastoreId: self.datastoreId) }
}
