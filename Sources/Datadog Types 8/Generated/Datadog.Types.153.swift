public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageTopAvgMetricsPagination: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextRecordId: String?
        public var totalNumberOfRecords: Int64?

        public init(limit: Int64? = nil, nextRecordId: String? = nil, totalNumberOfRecords: Int64? = nil) {
            self.limit = limit
            self.nextRecordId = nextRecordId
            self.totalNumberOfRecords = totalNumberOfRecords
        }
    }
}
