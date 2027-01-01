import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayloadMetaPage: Hashable, Sendable, JSON.Coded {
        @Named("hasMore")
        public var hasMore: Bool?
        @Named("totalCount")
        public var totalCount: Int64?
        @Named("totalFilteredCount")
        public var totalFilteredCount: Int64?

        public init(hasMore: Bool? = nil, totalCount: Int64? = nil, totalFilteredCount: Int64? = nil) {
            self.hasMore = hasMore
            self.totalCount = totalCount
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
