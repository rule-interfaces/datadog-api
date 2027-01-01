public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksOAuth2ClientCredentialsResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var accessTokenUrl: String?
        public var audience: String?
        public var clientId: String?
        public var name: String?
        public var `protocol`: String?
        public var scope: String?

        public init(accessTokenUrl: String? = nil, audience: String? = nil, clientId: String? = nil, name: String? = nil, protocol: String? = nil, scope: String? = nil) {
            self.accessTokenUrl = accessTokenUrl
            self.audience = audience
            self.clientId = clientId
            self.name = name
            self.`protocol` = `protocol`
            self.scope = scope
        }
    }
}
