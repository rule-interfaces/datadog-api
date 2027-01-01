public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanFilter: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var mlApp: String?
        public var query: String?
        public var spanId: String?
        public var spanKind: String?
        public var spanName: String?
        public var tags: [String: String]?
        public var to: String?
        public var traceId: String?

        public init(
            from: String? = nil,
            mlApp: String? = nil,
            query: String? = nil,
            spanId: String? = nil,
            spanKind: String? = nil,
            spanName: String? = nil,
            tags: [String: String]? = nil,
            to: String? = nil,
            traceId: String? = nil
        ) {
            self.from = from
            self.mlApp = mlApp
            self.query = query
            self.spanId = spanId
            self.spanKind = spanKind
            self.spanName = spanName
            self.tags = tags
            self.to = to
            self.traceId = traceId
        }
    }
}
