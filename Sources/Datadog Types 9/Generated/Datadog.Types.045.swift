public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowInstanceCreateMeta: Hashable, Sendable, JSON.Coded {
        public var payload: JSON?

        public init(payload: JSON? = nil) {
            self.payload = payload
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyListResponse: Hashable, Sendable, JSON.Coded {
        public var apiKeys: [Datadog.ApiKey]?

        public init(apiKeys: [Datadog.ApiKey]? = nil) {
            self.apiKeys = apiKeys
        }
    }
}
