public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSServiceAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPSTSServiceAccount?

        public init(data: Datadog.GCPSTSServiceAccount? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebhooksOAuth2ClientCredentialsResponseData

        public init(data: Datadog.WebhooksOAuth2ClientCredentialsResponseData) {
            self.data = data
        }
    }
}
