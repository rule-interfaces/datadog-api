public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_8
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

extension DatadogContracts17.V2.ReferenceTables.Tables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rows: Rows.Interface, Sendable {
        public protocol Interface {
            var list: DatadogContracts17.V2.ReferenceTables.Tables.Rows.List { get }
            func get(id: String, _ query: DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.TableRowResourceArray
            func create(id: String, _ request: DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.Create) async throws(Datadog.Failure)
            func delete(id: String, _ request: DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows: HTTP.Interface {}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reference-tables/tables"
        \.id
        "rows"
        HTTP.Query.form(DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.GetQuery.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reference-tables/tables"
        \.id
        "rows"
        HTTP.Body.json(DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.Create.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/reference-tables/tables"
        \.id
        "rows"
        HTTP.Body.json(DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request.Delete.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows {
    public enum Request {}
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var rowId: [String]

        public init(rowId: [String]) {
            self.rowId = rowId
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.BatchUpsertRowsRequestData]

        public init(data: [Datadog.BatchUpsertRowsRequestData]) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TableRowResourceIdentifier]

        public init(data: [Datadog.TableRowResourceIdentifier]) {
            self.data = data
        }
    }
}
