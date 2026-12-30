import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionsPageMeta: Hashable, Sendable, JSON.Coded {
        @Named("pageNumber")
        public var pageNumber: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("totalCount")
        public var totalCount: Int64?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil, totalCount: Int64? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.totalCount = totalCount
        }
    }
}
