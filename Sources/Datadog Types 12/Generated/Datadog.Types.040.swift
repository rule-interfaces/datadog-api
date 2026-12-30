public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var histogram: Datadog.LogsGroupByHistogram?
        public var limit: Int64?
        public var missing: Datadog.LogsGroupByMissing?
        public var sort: Datadog.LogsAggregateSort?
        public var total: Datadog.LogsGroupByTotal?

        public init(
            facet: String,
            histogram: Datadog.LogsGroupByHistogram? = nil,
            limit: Int64? = nil,
            missing: Datadog.LogsGroupByMissing? = nil,
            sort: Datadog.LogsAggregateSort? = nil,
            total: Datadog.LogsGroupByTotal? = nil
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
