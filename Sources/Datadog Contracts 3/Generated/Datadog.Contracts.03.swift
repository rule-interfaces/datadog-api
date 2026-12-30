public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_15
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActionsDatastores: ActionsDatastores.Interface, Sendable {
        public protocol Interface {
            var items: DatadogContracts3.V2.ActionsDatastores.Items { get }
            func list() async throws(Datadog.Failure) -> Datadog.DatastoreArray
            func create(_ request: DatadogContracts3.V2.ActionsDatastores.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateAppsDatastoreResponse
            func get(datastoreId: String) async throws(Datadog.Failure) -> Datadog.Datastore
            func update(datastoreId: String, _ request: DatadogContracts3.V2.ActionsDatastores.Request.Update) async throws(Datadog.Failure) -> Datadog.Datastore
            func delete(datastoreId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.ActionsDatastores: HTTP.Interface {}

extension DatadogContracts3.V2.ActionsDatastores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions-datastores"
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions-datastores"
        HTTP.Body.json(DatadogContracts3.V2.ActionsDatastores.Request.Create.self)
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions-datastores"
        \.datastoreId
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/actions-datastores"
        \.datastoreId
        HTTP.Body.json(DatadogContracts3.V2.ActionsDatastores.Request.Update.self)
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions-datastores"
        \.datastoreId
    }
}

extension DatadogContracts3.V2.ActionsDatastores {
    public enum Request {}
}

extension DatadogContracts3.V2.ActionsDatastores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateAppsDatastoreRequestData?

        public init(data: Datadog.CreateAppsDatastoreRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.ActionsDatastores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppsDatastoreRequestData?

        public init(data: Datadog.UpdateAppsDatastoreRequestData? = nil) {
            self.data = data
        }
    }
}
