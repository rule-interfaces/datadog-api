public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts4.V2.Apicatalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var openapi: DatadogContracts4.V2.Apicatalog.Api.Openapi { get }
            func list(_ query: DatadogContracts4.V2.Apicatalog.Api.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListAPIsResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Apicatalog.Api: HTTP.Interface {}

extension DatadogContracts4.V2.Apicatalog.Api.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apicatalog/api"
        HTTP.Query.form(DatadogContracts4.V2.Apicatalog.Api.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.Apicatalog.Api.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/apicatalog/api"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.Apicatalog.Api {
    public enum Request {}
}

extension DatadogContracts4.V2.Apicatalog.Api.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(query: String? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil) {
            self.query = query
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}
