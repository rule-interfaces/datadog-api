public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_13
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.ActionsDatastores.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(datastoreId: String, _ request: DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Request.Create) async throws(Datadog.Failure) -> Datadog.PutAppsDatastoreItemResponseArray
            func delete(datastoreId: String, _ request: DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Request.Delete) async throws(Datadog.Failure) -> Datadog.DeleteAppsDatastoreItemResponseArray
        }
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Items.Bulk: HTTP.Interface {}

extension DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions-datastores"
        \.datastoreId
        "items/bulk"
        HTTP.Body.json(DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Request.Create.self)
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions-datastores"
        \.datastoreId
        "items/bulk"
        HTTP.Body.json(DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Request.Delete.self)
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Items.Bulk {
    public enum Request {}
}

extension DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BulkPutAppsDatastoreItemsRequestData?

        public init(data: Datadog.BulkPutAppsDatastoreItemsRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Items.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BulkDeleteAppsDatastoreItemsRequestData?

        public init(data: Datadog.BulkDeleteAppsDatastoreItemsRequestData? = nil) {
            self.data = data
        }
    }
}
