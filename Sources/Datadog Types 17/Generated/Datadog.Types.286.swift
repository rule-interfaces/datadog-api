public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreshserviceAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.FreshserviceAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.FreshserviceAPIKeyUpdateApiKey?
        public var domain: Datadog.FreshserviceAPIKeyUpdateDomain?

        public init(apiKey: Datadog.FreshserviceAPIKeyUpdateApiKey? = nil, domain: Datadog.FreshserviceAPIKeyUpdateDomain? = nil) {
            self.apiKey = apiKey
            self.domain = domain
            self.type = .freshserviceApiKey
        }

        private init(type: Datadog.FreshserviceAPIKeyUpdate.TypeValue, apiKey: Datadog.FreshserviceAPIKeyUpdateApiKey?, domain: Datadog.FreshserviceAPIKeyUpdateDomain?) {
            self.type = type
            self.apiKey = apiKey
            self.domain = domain
        }
    }
}

extension Datadog.FreshserviceAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FreshserviceAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freshserviceApiKey = "FreshserviceAPIKey"
    }
}
