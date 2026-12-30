public import Datadog_Types_1
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFunnelGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var limit: Int64?
        public var shouldExcludeMissing: Bool?
        public var sort: Datadog.ProductAnalyticsFunnelGroupBySort?
        public var target: Datadog.UserJourneySearchTarget?

        public init(facet: String, limit: Int64? = nil, shouldExcludeMissing: Bool? = nil, sort: Datadog.ProductAnalyticsFunnelGroupBySort? = nil, target: Datadog.UserJourneySearchTarget? = nil) {
            self.facet = facet
            self.limit = limit
            self.shouldExcludeMissing = shouldExcludeMissing
            self.sort = sort
            self.target = target
        }
    }
}
