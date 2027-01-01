public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_10
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_21

extension Datadog.Path.V2.ActionsDatastore {
    public struct Items: Sendable {
        package let contract: DatadogContracts.API
        package let datastoreId: String
    }
}

extension Datadog.Path.V2.ActionsDatastore {
    public var items: Datadog.Path.V2.ActionsDatastore.Items { .init(contract: contract, datastoreId: datastoreId) }
}

extension Datadog.Path.V2.ActionsDatastore.Items {
    public func list(
        filter: String? = nil,
        itemKey: String? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ItemApiPayloadArray {
        try await self.contract.v2.actionsDatastores.items.list(
            datastoreId: self.datastoreId,
            DatadogContracts1.V2.ActionsDatastores.Items.Request.ListQuery(filter: filter, itemKey: itemKey, pageLimit: pageLimit, pageOffset: pageOffset, sort: sort)
        )
    }

    public func update(data: Datadog.UpdateAppsDatastoreItemRequestData? = nil) async throws(Datadog.Failure) -> Datadog.ItemApiPayload {
        try await self.contract.v2.actionsDatastores.items.update(datastoreId: self.datastoreId, DatadogContracts1.V2.ActionsDatastores.Items.Request.Update(data: data))
    }

    public func delete(data: Datadog.DeleteAppsDatastoreItemRequestData? = nil) async throws(Datadog.Failure) -> Datadog.DeleteAppsDatastoreItemResponse {
        try await self.contract.v2.actionsDatastores.items.delete(datastoreId: self.datastoreId, DatadogContracts1.V2.ActionsDatastores.Items.Request.Delete(data: data))
    }
}
