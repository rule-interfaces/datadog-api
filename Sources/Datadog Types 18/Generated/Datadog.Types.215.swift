public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAPIToken: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.OktaAPITokenApiToken
        public var domain: Datadog.OktaAPITokenDomain
        public let type: Datadog.OktaAPIToken.TypeValue

        public init(apiToken: Datadog.OktaAPITokenApiToken, domain: Datadog.OktaAPITokenDomain) {
            self.apiToken = apiToken
            self.domain = domain
            self.type = .oktaApiToken
        }

        private init(apiToken: Datadog.OktaAPITokenApiToken, domain: Datadog.OktaAPITokenDomain, type: Datadog.OktaAPIToken.TypeValue) {
            self.apiToken = apiToken
            self.domain = domain
            self.type = type
        }
    }
}

extension Datadog.OktaAPIToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaAPIToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oktaApiToken = "OktaAPIToken"
    }
}
