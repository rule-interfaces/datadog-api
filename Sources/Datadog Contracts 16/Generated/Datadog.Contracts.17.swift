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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.Permissions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.PermissionsResponse
        }
    }
}

extension DatadogContracts16.V2.Permissions: HTTP.Interface {}

extension DatadogContracts16.V2.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/permissions"
        HTTP.Query.form(DatadogContracts16.V2.Permissions.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.Permissions {
    public enum Request {}
}

extension DatadogContracts16.V2.Permissions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeScopes: Bool?

        public init(includeScopes: Bool? = nil) {
            self.includeScopes = includeScopes
        }
    }
}
