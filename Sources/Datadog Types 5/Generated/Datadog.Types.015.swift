public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAccountAttributes: Hashable, Sendable, JSON.Coded {
        public var authMethod: String
        public var domain: String
        public var name: String
        public var apiKey: String?
        public var clientId: String?
        public var clientSecret: String?

        public init(authMethod: String, domain: String, name: String, apiKey: String? = nil, clientId: String? = nil, clientSecret: String? = nil) {
            self.authMethod = authMethod
            self.domain = domain
            self.name = name
            self.apiKey = apiKey
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}
