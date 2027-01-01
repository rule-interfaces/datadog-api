public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFindingsPage: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var totalFilteredCount: Int64?

        public init(cursor: String? = nil, totalFilteredCount: Int64? = nil) {
            self.cursor = cursor
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
