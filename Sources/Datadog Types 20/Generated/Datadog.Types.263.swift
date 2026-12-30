import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksAuthMethodRelationships: Hashable, Sendable, JSON.Coded {
        @Named("oauth2-client-credentials")
        public var oauth2ClientCredentials: Datadog.WebhooksOAuth2ClientCredentialsRelationship?

        public init(oauth2ClientCredentials: Datadog.WebhooksOAuth2ClientCredentialsRelationship? = nil) {
            self.oauth2ClientCredentials = oauth2ClientCredentials
        }
    }
}
