public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksAuthMethodsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.WebhooksAuthMethodResponseData]
        public var included: [Datadog.WebhooksOAuth2ClientCredentialsResponseData]?

        public init(data: [Datadog.WebhooksAuthMethodResponseData], included: [Datadog.WebhooksOAuth2ClientCredentialsResponseData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
