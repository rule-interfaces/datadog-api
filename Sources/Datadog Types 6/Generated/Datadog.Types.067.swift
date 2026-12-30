public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveSessionsSearchAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: String
        public var to: Int64
        public var cursor: String?
        public var hideRetained: Bool?
        public var limit: Int32?

        public init(from: Int64, query: String, to: Int64, cursor: String? = nil, hideRetained: Bool? = nil, limit: Int32? = nil) {
            self.from = from
            self.query = query
            self.to = to
            self.cursor = cursor
            self.hideRetained = hideRetained
            self.limit = limit
        }
    }
}
