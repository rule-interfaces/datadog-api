public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryMetricsSeriesMetadata: Hashable, Sendable, JSON.Coded {
        public var aggr: String?
        public var expression: String?
        public var metric: String?
        public var queryIndex: Int64?
        public var scope: String?
        public var unit: [Datadog.SLOHistoryMetricsSeriesMetadataUnit?]?

        public init(
            aggr: String? = nil,
            expression: String? = nil,
            metric: String? = nil,
            queryIndex: Int64? = nil,
            scope: String? = nil,
            unit: [Datadog.SLOHistoryMetricsSeriesMetadataUnit?]? = nil
        ) {
            self.aggr = aggr
            self.expression = expression
            self.metric = metric
            self.queryIndex = queryIndex
            self.scope = scope
            self.unit = unit
        }
    }
}
