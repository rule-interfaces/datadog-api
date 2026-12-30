public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsQueryMetadata: Hashable, Sendable, JSON.Coded {
        public var aggr: String?
        public var attributes: JSON?
        public var displayName: String?
        public var end: Int64?
        public var expression: String?
        public var interval: Int64?
        public var length: Int64?
        public var metric: String?
        public var pointlist: [[Double?]]?
        public var queryIndex: Int64?
        public var scope: String?
        public var start: Int64?
        public var tagSet: [String]?
        public var unit: [Datadog.MetricsQueryUnit?]?

        public init(
            aggr: String? = nil,
            attributes: JSON? = nil,
            displayName: String? = nil,
            end: Int64? = nil,
            expression: String? = nil,
            interval: Int64? = nil,
            length: Int64? = nil,
            metric: String? = nil,
            pointlist: [[Double?]]? = nil,
            queryIndex: Int64? = nil,
            scope: String? = nil,
            start: Int64? = nil,
            tagSet: [String]? = nil,
            unit: [Datadog.MetricsQueryUnit?]? = nil
        ) {
            self.aggr = aggr
            self.attributes = attributes
            self.displayName = displayName
            self.end = end
            self.expression = expression
            self.interval = interval
            self.length = length
            self.metric = metric
            self.pointlist = pointlist
            self.queryIndex = queryIndex
            self.scope = scope
            self.start = start
            self.tagSet = tagSet
            self.unit = unit
        }
    }
}
