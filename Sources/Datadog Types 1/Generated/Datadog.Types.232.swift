public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSResourceTypeTagFilter: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var custom: Bool?
        public var resourceTypes: [String]?
        public var service: String?

        public init(expression: String, custom: Bool? = nil, resourceTypes: [String]? = nil, service: String? = nil) {
            self.expression = expression
            self.custom = custom
            self.resourceTypes = resourceTypes
            self.service = service
        }
    }
}
