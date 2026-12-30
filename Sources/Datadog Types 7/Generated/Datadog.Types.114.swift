public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFindingsAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var tags: [String]?
        public var timestamp: Int64?

        public init(attributes: JSON? = nil, tags: [String]? = nil, timestamp: Int64? = nil) {
            self.attributes = attributes
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}
