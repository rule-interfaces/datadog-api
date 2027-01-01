public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorSearchResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var page: Int64?
        public var pageCount: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(page: Int64? = nil, pageCount: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.page = page
            self.pageCount = pageCount
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}
