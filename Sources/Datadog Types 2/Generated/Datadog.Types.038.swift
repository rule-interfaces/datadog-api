public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmUnifiedHostsMeta: Hashable, Sendable, JSON.Coded {
        public var pageIndex: Int64
        public var pageSize: Int64
        public var totalFiltered: Int64
        public var totalPages: Int64

        public init(pageIndex: Int64, pageSize: Int64, totalFiltered: Int64, totalPages: Int64) {
            self.pageIndex = pageIndex
            self.pageSize = pageSize
            self.totalFiltered = totalFiltered
            self.totalPages = totalPages
        }
    }
}
