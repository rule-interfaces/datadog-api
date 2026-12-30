public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts23.V1.Query.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MetricsQueryResponse
        }
    }
}

extension DatadogContracts23.V1.Query: HTTP.Interface {}

extension DatadogContracts23.V1.Query.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/query"
        HTTP.Query.form(DatadogContracts23.V1.Query.Request.GetQuery.self)
    }
}

extension DatadogContracts23.V1.Query {
    public enum Request {}
}

extension DatadogContracts23.V1.Query.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var from: Int64
        public var to: Int64
        public var query: String

        public init(from: Int64, to: Int64, query: String) {
            self.from = from
            self.to = to
            self.query = query
        }
    }
}
