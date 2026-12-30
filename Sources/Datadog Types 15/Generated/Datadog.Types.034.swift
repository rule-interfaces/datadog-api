public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WebhooksOAuth2ClientCredentialsUpdateAttributes
        public let type: Datadog.WebhooksOAuth2ClientCredentialsUpdateData.TypeValue

        public init(attributes: Datadog.WebhooksOAuth2ClientCredentialsUpdateAttributes) {
            self.attributes = attributes
            self.type = .webhooksAuthMethodOauth2ClientCredentials
        }

        private init(attributes: Datadog.WebhooksOAuth2ClientCredentialsUpdateAttributes, type: Datadog.WebhooksOAuth2ClientCredentialsUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.WebhooksOAuth2ClientCredentialsUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebhooksOAuth2ClientCredentialsUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhooksAuthMethodOauth2ClientCredentials = "webhooks-auth-method-oauth2-client-credentials"
    }
}
