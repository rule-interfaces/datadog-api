public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var filterBy: [String]?
        public var limit: Int64?
        public var searchBy: String?

        public init(metric: String, filterBy: [String]? = nil, limit: Int64? = nil, searchBy: String? = nil) {
            self.metric = metric
            self.filterBy = filterBy
            self.limit = limit
            self.searchBy = searchBy
        }
    }
}
