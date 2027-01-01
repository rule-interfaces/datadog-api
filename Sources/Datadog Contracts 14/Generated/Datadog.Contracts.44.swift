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

extension DatadogContracts14.V1.Monitor.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts14.V1.Monitor.Groups.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.MonitorGroupSearchResponse
        }
    }
}

extension DatadogContracts14.V1.Monitor.Groups.Search: HTTP.Interface {}

extension DatadogContracts14.V1.Monitor.Groups.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/monitor/groups/search"
        HTTP.Query.form(DatadogContracts14.V1.Monitor.Groups.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts14.V1.Monitor.Groups.Search {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Monitor.Groups.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        public var page: Int64?
        public var perPage: Int64?
        public var sort: String?

        public init(query: String? = nil, page: Int64? = nil, perPage: Int64? = nil, sort: String? = nil) {
            self.query = query
            self.page = page
            self.perPage = perPage
            self.sort = sort
        }
    }
}
