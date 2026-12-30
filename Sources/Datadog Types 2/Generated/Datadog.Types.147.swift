public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentResourceResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var resourceType: String
        public var enableCustomMetrics: Bool?
        public var id: String?
        public var tags: [String]?

        public init(resourceType: String, enableCustomMetrics: Bool? = nil, id: String? = nil, tags: [String]? = nil) {
            self.resourceType = resourceType
            self.enableCustomMetrics = enableCustomMetrics
            self.id = id
            self.tags = tags
        }
    }
}
