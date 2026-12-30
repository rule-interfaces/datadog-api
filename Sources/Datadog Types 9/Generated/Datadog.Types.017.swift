public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelinesGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var histogram: Datadog.CIAppGroupByHistogram?
        public var limit: Int64?
        public var missing: Datadog.CIAppGroupByMissing?
        public var sort: Datadog.CIAppAggregateSort?
        public var total: Datadog.CIAppGroupByTotal?

        public init(
            facet: String,
            histogram: Datadog.CIAppGroupByHistogram? = nil,
            limit: Int64? = nil,
            missing: Datadog.CIAppGroupByMissing? = nil,
            sort: Datadog.CIAppAggregateSort? = nil,
            total: Datadog.CIAppGroupByTotal? = nil
        ) {
            self.facet = facet
            self.histogram = histogram
            self.limit = limit
            self.missing = missing
            self.sort = sort
            self.total = total
        }
    }
}
