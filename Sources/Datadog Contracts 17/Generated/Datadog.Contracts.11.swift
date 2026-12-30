import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(id: String, _ query: DatadogContracts17.V2.ReferenceTables.Tables.Rows.List.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.ListRowsResponse
        }
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.List: HTTP.Interface {}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/reference-tables/tables"
        \.id
        "rows/list"
        HTTP.Query.form(DatadogContracts17.V2.ReferenceTables.Tables.Rows.List.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.List {
    public enum RequestValues {}
}

extension DatadogContracts17.V2.ReferenceTables.Tables.Rows.List.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[continuation_token]")
        public var pageContinuationToken: String?

        public init(pageLimit: Int64? = nil, pageContinuationToken: String? = nil) {
            self.pageLimit = pageLimit
            self.pageContinuationToken = pageContinuationToken
        }
    }
}
