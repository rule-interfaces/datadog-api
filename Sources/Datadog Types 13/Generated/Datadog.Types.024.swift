public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var histogram: Datadog.RUMGroupByHistogram?
        public var limit: Int64?
        public var missing: Datadog.RUMGroupByMissing?
        public var sort: Datadog.RUMAggregateSort?
        public var total: Datadog.RUMGroupByTotal?

        public init(
            facet: String,
            histogram: Datadog.RUMGroupByHistogram? = nil,
            limit: Int64? = nil,
            missing: Datadog.RUMGroupByMissing? = nil,
            sort: Datadog.RUMAggregateSort? = nil,
            total: Datadog.RUMGroupByTotal? = nil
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
