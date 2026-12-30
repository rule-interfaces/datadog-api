public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreshserviceAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.FreshserviceAPIKeyApiKey
        public var domain: Datadog.FreshserviceAPIKeyDomain
        public let type: Datadog.FreshserviceAPIKey.TypeValue

        public init(apiKey: Datadog.FreshserviceAPIKeyApiKey, domain: Datadog.FreshserviceAPIKeyDomain) {
            self.apiKey = apiKey
            self.domain = domain
            self.type = .freshserviceApiKey
        }

        private init(apiKey: Datadog.FreshserviceAPIKeyApiKey, domain: Datadog.FreshserviceAPIKeyDomain, type: Datadog.FreshserviceAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.domain = domain
            self.type = type
        }
    }
}

extension Datadog.FreshserviceAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FreshserviceAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freshserviceApiKey = "FreshserviceAPIKey"
    }
}
