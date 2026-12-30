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

extension DatadogContracts7.V2.Deletion {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            var cancel: DatadogContracts7.V2.Deletion.Requests.Cancel { get }
            func list(_ query: DatadogContracts7.V2.Deletion.Requests.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GetDataDeletionsResponseBody
        }
    }
}

extension DatadogContracts7.V2.Deletion.Requests: HTTP.Interface {}

extension DatadogContracts7.V2.Deletion.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/deletion/requests"
        HTTP.Query.form(DatadogContracts7.V2.Deletion.Requests.Request.ListQuery.self)
    }
}

extension DatadogContracts7.V2.Deletion.Requests {
    public enum Request {}
}

extension DatadogContracts7.V2.Deletion.Requests.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var nextPage: String?
        public var product: String?
        public var query: String?
        public var status: String?
        public var pageSize: Int64?

        public init(nextPage: String? = nil, product: String? = nil, query: String? = nil, status: String? = nil, pageSize: Int64? = nil) {
            self.nextPage = nextPage
            self.product = product
            self.query = query
            self.status = status
            self.pageSize = pageSize
        }
    }
}
