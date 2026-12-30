public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.ApiKey?

        public init(apiKey: Datadog.ApiKey? = nil) {
            self.apiKey = apiKey
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyListResponse: Hashable, Sendable, JSON.Coded {
        public var applicationKeys: [Datadog.ApplicationKey]?

        public init(applicationKeys: [Datadog.ApplicationKey]? = nil) {
            self.applicationKeys = applicationKeys
        }
    }
}
