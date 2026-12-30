public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelinesQueryFilter: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var query: String?
        public var to: String?

        public init(from: String? = nil, query: String? = nil, to: String? = nil) {
            self.from = from
            self.query = query
            self.to = to
        }
    }
}
