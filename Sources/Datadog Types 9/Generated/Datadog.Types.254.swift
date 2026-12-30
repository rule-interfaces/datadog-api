import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsRelationshipData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.WebhooksOAuth2ClientCredentialsRelationshipData.TypeValue.webhooksAuthMethodOauth2ClientCredentials)
        public let type: Datadog.WebhooksOAuth2ClientCredentialsRelationshipData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .webhooksAuthMethodOauth2ClientCredentials
        }

        private init(type: Datadog.WebhooksOAuth2ClientCredentialsRelationshipData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.WebhooksOAuth2ClientCredentialsRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WebhooksOAuth2ClientCredentialsRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhooksAuthMethodOauth2ClientCredentials = "webhooks-auth-method-oauth2-client-credentials"
    }
}
