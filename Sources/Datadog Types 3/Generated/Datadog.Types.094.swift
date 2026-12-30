public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsPaginationMetaPage: Hashable, Sendable, JSON.Coded {
        public var firstOffset: Int64?
        public var lastOffset: Int64?
        public var limit: Int64?
        public var nextOffset: Int64?
        public var offset: Int64?
        public var prevOffset: Int64?
        public var total: Int64?
        public var totalCount: Int64?
        public var totalFilteredCount: Int64?
        public var type: String?

        public init(
            firstOffset: Int64? = nil,
            lastOffset: Int64? = nil,
            limit: Int64? = nil,
            nextOffset: Int64? = nil,
            offset: Int64? = nil,
            prevOffset: Int64? = nil,
            total: Int64? = nil,
            totalCount: Int64? = nil,
            totalFilteredCount: Int64? = nil,
            type: String? = nil
        ) {
            self.firstOffset = firstOffset
            self.lastOffset = lastOffset
            self.limit = limit
            self.nextOffset = nextOffset
            self.offset = offset
            self.prevOffset = prevOffset
            self.total = total
            self.totalCount = totalCount
            self.totalFilteredCount = totalFilteredCount
            self.type = type
        }
    }
}
