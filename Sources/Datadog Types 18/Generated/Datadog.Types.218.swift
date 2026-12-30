public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAPITokenUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.OktaAPITokenUpdate.TypeValue
        public var apiToken: Datadog.OktaAPITokenUpdateApiToken?
        public var domain: Datadog.OktaAPITokenUpdateDomain?

        public init(apiToken: Datadog.OktaAPITokenUpdateApiToken? = nil, domain: Datadog.OktaAPITokenUpdateDomain? = nil) {
            self.apiToken = apiToken
            self.domain = domain
            self.type = .oktaApiToken
        }

        private init(type: Datadog.OktaAPITokenUpdate.TypeValue, apiToken: Datadog.OktaAPITokenUpdateApiToken?, domain: Datadog.OktaAPITokenUpdateDomain?) {
            self.type = type
            self.apiToken = apiToken
            self.domain = domain
        }
    }
}

extension Datadog.OktaAPITokenUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaAPITokenUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oktaApiToken = "OktaAPIToken"
    }
}
