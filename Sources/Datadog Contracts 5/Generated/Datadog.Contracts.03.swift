public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts5.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts5.V2.CasesValue.Count.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CaseCountResponse
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Count: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/count"
        HTTP.Query.form(DatadogContracts5.V2.CasesValue.Count.Request.GetQuery.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Count {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Count.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var queryFilter: String?
        public var groupBys: String?
        public var limit: Int64?

        public init(queryFilter: String? = nil, groupBys: String? = nil, limit: Int64? = nil) {
            self.queryFilter = queryFilter
            self.groupBys = groupBys
            self.limit = limit
        }
    }
}
