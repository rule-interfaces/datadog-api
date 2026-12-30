public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2EventAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.V2EventAttributesAttributes?
        public var message: String?
        public var tags: [String]?
        public var timestamp: String?

        public init(attributes: Datadog.V2EventAttributesAttributes? = nil, message: String? = nil, tags: [String]? = nil, timestamp: String? = nil) {
            self.attributes = attributes
            self.message = message
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}
