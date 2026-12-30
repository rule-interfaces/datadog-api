public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var apiSecret: String
        public var resources: [Datadog.ConfluentAccountResourceAttributes]?
        public var tags: [String]?

        public init(apiKey: String, apiSecret: String, resources: [Datadog.ConfluentAccountResourceAttributes]? = nil, tags: [String]? = nil) {
            self.apiKey = apiKey
            self.apiSecret = apiSecret
            self.resources = resources
            self.tags = tags
        }
    }
}
