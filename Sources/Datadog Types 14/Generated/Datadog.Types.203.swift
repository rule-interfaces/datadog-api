public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var histogram: Datadog.SpansGroupByHistogram?
        public var limit: Int64?
        public var missing: Datadog.SpansGroupByMissing?
        public var sort: Datadog.SpansAggregateSort?
        public var total: Datadog.SpansGroupByTotal?

        public init(
            facet: String,
            histogram: Datadog.SpansGroupByHistogram? = nil,
            limit: Int64? = nil,
            missing: Datadog.SpansGroupByMissing? = nil,
            sort: Datadog.SpansAggregateSort? = nil,
            total: Datadog.SpansGroupByTotal? = nil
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
