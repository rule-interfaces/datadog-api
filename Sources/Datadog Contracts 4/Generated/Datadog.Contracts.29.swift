import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalOrgs: GlobalOrgs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts4.V2.GlobalOrgs.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GlobalOrgsResponse
        }
    }
}

extension DatadogContracts4.V2.GlobalOrgs: HTTP.Interface {}

extension DatadogContracts4.V2.GlobalOrgs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/global_orgs"
        HTTP.Query.form(DatadogContracts4.V2.GlobalOrgs.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.GlobalOrgs {
    public enum Request {}
}

extension DatadogContracts4.V2.GlobalOrgs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var userHandle: String
        @Named("page[limit]")
        public var pageLimit: Int32?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(userHandle: String, pageLimit: Int32? = nil, pageCursor: String? = nil) {
            self.userHandle = userHandle
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
        }
    }
}
