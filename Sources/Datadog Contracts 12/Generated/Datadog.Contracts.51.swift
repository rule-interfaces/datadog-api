public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2ClientCredentials: Oauth2ClientCredentials.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.WebhooksOAuth2ClientCredentialsResponse
            func get(authMethodId: String) async throws(Datadog.Failure) -> Datadog.WebhooksOAuth2ClientCredentialsResponse
            func update(
                authMethodId: String,
                _ request: DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.WebhooksOAuth2ClientCredentialsResponse
            func delete(authMethodId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials"
        \.authMethodId
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials"
        \.authMethodId
        HTTP.Body.json(DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/webhooks/configuration/auth-method/oauth2-client-credentials"
        \.authMethodId
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebhooksOAuth2ClientCredentialsCreateData

        public init(data: Datadog.WebhooksOAuth2ClientCredentialsCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebhooksOAuth2ClientCredentialsUpdateData

        public init(data: Datadog.WebhooksOAuth2ClientCredentialsUpdateData) {
            self.data = data
        }
    }
}
