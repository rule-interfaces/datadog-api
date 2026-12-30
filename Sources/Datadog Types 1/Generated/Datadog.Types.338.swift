public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLogSourceTagFilter: Hashable, Sendable, JSON.Coded {
        public var source: String?
        public var tags: [String]?

        public init(source: String? = nil, tags: [String]? = nil) {
            self.source = source
            self.tags = tags
        }
    }
}
