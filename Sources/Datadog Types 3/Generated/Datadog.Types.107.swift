public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrgsMetaPage: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int32?
        public var nextCursor: String?
        public var prevCursor: String?
        public var type: String?

        public init(cursor: String? = nil, limit: Int32? = nil, nextCursor: String? = nil, prevCursor: String? = nil, type: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.nextCursor = nextCursor
            self.prevCursor = prevCursor
            self.type = type
        }
    }
}
