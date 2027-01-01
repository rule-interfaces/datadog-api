import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.ActionsDatastores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var bulk: DatadogContracts1.V2.ActionsDatastores.Items.Bulk { get }
            func list(datastoreId: String, _ query: DatadogContracts1.V2.ActionsDatastores.Items.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ItemApiPayloadArray
            func update(datastoreId: String, _ request: DatadogContracts1.V2.ActionsDatastores.Items.Request.Update) async throws(Datadog.Failure) -> Datadog.ItemApiPayload
            func delete(datastoreId: String, _ request: DatadogContracts1.V2.ActionsDatastores.Items.Request.Delete) async throws(Datadog.Failure) -> Datadog.DeleteAppsDatastoreItemResponse
        }
    }
}

extension DatadogContracts1.V2.ActionsDatastores.Items: HTTP.Interface {}

extension DatadogContracts1.V2.ActionsDatastores.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions-datastores"
        \.datastoreId
        "items"
        HTTP.Query.form(DatadogContracts1.V2.ActionsDatastores.Items.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.ActionsDatastores.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/actions-datastores"
        \.datastoreId
        "items"
        HTTP.Body.json(DatadogContracts1.V2.ActionsDatastores.Items.Request.Update.self)
    }
}

extension DatadogContracts1.V2.ActionsDatastores.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions-datastores"
        \.datastoreId
        "items"
        HTTP.Body.json(DatadogContracts1.V2.ActionsDatastores.Items.Request.Delete.self)
    }
}

extension DatadogContracts1.V2.ActionsDatastores.Items {
    public enum Request {}
}

extension DatadogContracts1.V2.ActionsDatastores.Items.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var filter: String?
        public var itemKey: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var sort: String?

        public init(filter: String? = nil, itemKey: String? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil, sort: String? = nil) {
            self.filter = filter
            self.itemKey = itemKey
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.sort = sort
        }
    }
}

extension DatadogContracts1.V2.ActionsDatastores.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppsDatastoreItemRequestData?

        public init(data: Datadog.UpdateAppsDatastoreItemRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.ActionsDatastores.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeleteAppsDatastoreItemRequestData?

        public init(data: Datadog.DeleteAppsDatastoreItemRequestData? = nil) {
            self.data = data
        }
    }
}
