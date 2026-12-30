public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNamespaceTagFilter: Hashable, Sendable, JSON.Coded {
        public var namespace: String?
        public var tags: [String]?

        public init(namespace: String? = nil, tags: [String]? = nil) {
            self.namespace = namespace
            self.tags = tags
        }
    }
}
