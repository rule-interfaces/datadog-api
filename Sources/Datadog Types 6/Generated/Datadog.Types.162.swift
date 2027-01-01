public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveSessionsPage: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var nextCursor: String?

        public init(totalCount: Int64, nextCursor: String? = nil) {
            self.totalCount = totalCount
            self.nextCursor = nextCursor
        }
    }
}
