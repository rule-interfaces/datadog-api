public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMAgentsMetadata: Hashable, Sendable, JSON.Coded {
        public var pageIndex: Int64?
        public var pageSize: Int64?
        public var totalFiltered: Int64?

        public init(pageIndex: Int64? = nil, pageSize: Int64? = nil, totalFiltered: Int64? = nil) {
            self.pageIndex = pageIndex
            self.pageSize = pageSize
            self.totalFiltered = totalFiltered
        }
    }
}
