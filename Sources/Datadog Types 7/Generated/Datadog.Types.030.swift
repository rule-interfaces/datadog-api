import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityRiskScoresMeta: Hashable, Sendable, JSON.Coded {
        @Named("pageNumber")
        public var pageNumber: Int64
        @Named("pageSize")
        public var pageSize: Int64
        @Named("queryId")
        public var queryId: String
        @Named("totalRowCount")
        public var totalRowCount: Int64

        public init(pageNumber: Int64, pageSize: Int64, queryId: String, totalRowCount: Int64) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.queryId = queryId
            self.totalRowCount = totalRowCount
        }
    }
}
