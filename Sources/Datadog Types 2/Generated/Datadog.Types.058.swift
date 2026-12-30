public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var apiSecret: String
        public var tags: [String]?

        public init(apiKey: String, apiSecret: String, tags: [String]? = nil) {
            self.apiKey = apiKey
            self.apiSecret = apiSecret
            self.tags = tags
        }
    }
}
