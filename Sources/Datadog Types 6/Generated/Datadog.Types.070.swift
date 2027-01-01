public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResponseMeta: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var limit: Int64
        public var offset: Int64
        public var total: Int64

        public init(count: Int64, limit: Int64, offset: Int64, total: Int64) {
            self.count = count
            self.limit = limit
            self.offset = offset
            self.total = total
        }
    }
}
