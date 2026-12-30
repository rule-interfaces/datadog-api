public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var accessTokenUrl: String
        public var clientId: String
        public var clientSecret: String
        public var name: String
        public var audience: String?
        public var scope: String?

        public init(accessTokenUrl: String, clientId: String, clientSecret: String, name: String, audience: String? = nil, scope: String? = nil) {
            self.accessTokenUrl = accessTokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.name = name
            self.audience = audience
            self.scope = scope
        }
    }
}
