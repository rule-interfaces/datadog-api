public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WebhooksOAuth2ClientCredentialsResponseAttributes
        public var id: String
        public let type: Datadog.WebhooksOAuth2ClientCredentialsResponseData.TypeValue

        public init(attributes: Datadog.WebhooksOAuth2ClientCredentialsResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .webhooksAuthMethodOauth2ClientCredentials
        }

        private init(attributes: Datadog.WebhooksOAuth2ClientCredentialsResponseAttributes, id: String, type: Datadog.WebhooksOAuth2ClientCredentialsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.WebhooksOAuth2ClientCredentialsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebhooksOAuth2ClientCredentialsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhooksAuthMethodOauth2ClientCredentials = "webhooks-auth-method-oauth2-client-credentials"
    }
}
