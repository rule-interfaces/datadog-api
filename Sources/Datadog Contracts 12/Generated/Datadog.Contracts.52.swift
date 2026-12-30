public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Integration.Webhooks.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthMethod: AuthMethod.Interface, Sendable {
        public protocol Interface {
            var oauth2ClientCredentials: DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials { get }
            func list(_ query: DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.WebhooksAuthMethodsResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/webhooks/configuration/auth-method"
        HTTP.Query.form(DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}
