public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipHistoryPagination: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var nextCursor: String?

        public init(hasMore: Bool, nextCursor: String? = nil) {
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
