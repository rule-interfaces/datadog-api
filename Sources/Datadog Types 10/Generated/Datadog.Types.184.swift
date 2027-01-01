public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var resources: [Datadog.ConfluentResourceResponseAttributes]?
        public var tags: [String]?

        public init(apiKey: String, resources: [Datadog.ConfluentResourceResponseAttributes]? = nil, tags: [String]? = nil) {
            self.apiKey = apiKey
            self.resources = resources
            self.tags = tags
        }
    }
}
