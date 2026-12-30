public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebhooksOAuth2ClientCredentialsRelationshipData?

        public init(data: Datadog.WebhooksOAuth2ClientCredentialsRelationshipData? = nil) {
            self.data = data
        }
    }
}
