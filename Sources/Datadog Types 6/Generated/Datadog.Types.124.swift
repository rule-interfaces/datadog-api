public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var records: [[String: JSON]]?
        public var totalCount: Int64?

        public init(records: [[String: JSON]]? = nil, totalCount: Int64? = nil) {
            self.records = records
            self.totalCount = totalCount
        }
    }
}
