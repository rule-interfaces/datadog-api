public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_10
public import Datadog_Types_13
public import Datadog_Types_9

extension Datadog.Path.V2.ActionsDatastore.Items {
    public struct Bulk: Sendable {
        package let contract: DatadogContracts.API
        package let datastoreId: String
    }
}

extension Datadog.Path.V2.ActionsDatastore.Items {
    public var bulk: Datadog.Path.V2.ActionsDatastore.Items.Bulk { .init(contract: contract, datastoreId: datastoreId) }
}

extension Datadog.Path.V2.ActionsDatastore.Items.Bulk {
    public func create(data: Datadog.BulkPutAppsDatastoreItemsRequestData? = nil) async throws(Datadog.Failure) -> Datadog.PutAppsDatastoreItemResponseArray {
        try await self.contract.v2.actionsDatastores.items.bulk.create(datastoreId: self.datastoreId, DatadogContracts1.V2.ActionsDatastores.Items.Bulk.Request.Create(data: data))
    }

    public func delete(data: Datadog.BulkDeleteAppsDatastoreItemsRequestData? = nil) async throws(Datadog.Failure) -> Datadog.DeleteAppsDatastoreItemResponseArray {
        try await self.contract.v2.actionsDatastores.items.bulk.delete(datastoreId: self.datastoreId, DatadogContracts1.V2.ActionsDatastores.Items.Bulk.Request.Delete(data: data))
    }
}
