public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatUserMeta: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var nextCursor: String?

        public init(cursor: String? = nil, limit: Int64? = nil, nextCursor: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.nextCursor = nextCursor
        }
    }
}
