import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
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

extension DatadogContracts17.V2.ReferenceTables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tables: Tables.Interface, Sendable {
        public protocol Interface {
            var rows: DatadogContracts17.V2.ReferenceTables.Tables.Rows { get }
            func list(_ query: DatadogContracts17.V2.ReferenceTables.Tables.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TableResultV2Array
            func create(_ request: DatadogContracts17.V2.ReferenceTables.Tables.Request.Create) async throws(Datadog.Failure) -> Datadog.TableResultV2
            func get(id: String) async throws(Datadog.Failure) -> Datadog.TableResultV2
            func update(id: String, _ request: DatadogContracts17.V2.ReferenceTables.Tables.Request.Update) async throws(Datadog.Failure)
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables: HTTP.Interface {}

extension DatadogContracts17.V2.ReferenceTables.Tables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reference-tables/tables"
        HTTP.Query.form(DatadogContracts17.V2.ReferenceTables.Tables.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reference-tables/tables"
        HTTP.Body.json(DatadogContracts17.V2.ReferenceTables.Tables.Request.Create.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reference-tables/tables"
        \.id
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/reference-tables/tables"
        \.id
        HTTP.Body.json(DatadogContracts17.V2.ReferenceTables.Tables.Request.Update.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/reference-tables/tables"
        \.id
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables {
    public enum Request {}
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var sort: String?
        @Named("filter[status]")
        public var filterStatus: String?
        @Named("filter[table_name][exact]")
        public var filterTableNameExact: String?
        @Named("filter[table_name][contains]")
        public var filterTableNameContains: String?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil, sort: String? = nil, filterStatus: String? = nil, filterTableNameExact: String? = nil, filterTableNameContains: String? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.sort = sort
            self.filterStatus = filterStatus
            self.filterTableNameExact = filterTableNameExact
            self.filterTableNameContains = filterTableNameContains
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateTableRequestData?

        public init(data: Datadog.CreateTableRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchTableRequestData?

        public init(data: Datadog.PatchTableRequestData? = nil) {
            self.data = data
        }
    }
}
