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

extension DatadogContracts10.V2.Security.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(resourceId: String, _ query: DatadogContracts10.V2.Security.Ownership.History.Request.ListResourceIdQuery) async throws(Datadog.Failure) -> Datadog.OwnershipHistoryResponse
            func list(
                resourceId: String,
                ownerType: String,
                _ query: DatadogContracts10.V2.Security.Ownership.History.Request.ListResourceIdOwnerTypeQuery
            ) async throws(Datadog.Failure) -> Datadog.OwnershipHistoryResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership.History: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Ownership.History.ListResourceIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/ownership"
        \.resourceId
        "history"
        HTTP.Query.form(DatadogContracts10.V2.Security.Ownership.History.Request.ListResourceIdQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Ownership.History.ListResourceIdOwnerType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/ownership"
        \.resourceId
        \.ownerType
        "history"
        HTTP.Query.form(DatadogContracts10.V2.Security.Ownership.History.Request.ListResourceIdOwnerTypeQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Ownership.History {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Ownership.History.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListResourceIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership.History.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListResourceIdOwnerTypeQuery: Hashable, Sendable, Form::Form.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}
