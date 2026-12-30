public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentHostsPage: Hashable, Sendable, JSON.Coded {
        public var currentPage: Int64?
        public var pageSize: Int64?
        public var totalHosts: Int64?
        public var totalPages: Int64?

        public init(currentPage: Int64? = nil, pageSize: Int64? = nil, totalHosts: Int64? = nil, totalPages: Int64? = nil) {
            self.currentPage = currentPage
            self.pageSize = pageSize
            self.totalHosts = totalHosts
            self.totalPages = totalPages
        }
    }
}
