public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourcemapsListMetaPage: Hashable, Sendable, JSON.Coded {
        public var hasMoreResults: Bool
        public var totalFilteredCount: Int64
        public var nextCursor: String?

        public init(hasMoreResults: Bool, totalFilteredCount: Int64, nextCursor: String? = nil) {
            self.hasMoreResults = hasMoreResults
            self.totalFilteredCount = totalFilteredCount
            self.nextCursor = nextCursor
        }
    }
}
