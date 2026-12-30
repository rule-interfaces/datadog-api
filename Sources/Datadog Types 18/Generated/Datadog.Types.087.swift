public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsQueryResponse: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var fromDate: Int64?
        public var groupBy: [String]?
        public var message: String?
        public var query: String?
        public var resType: String?
        public var respVersion: Int64?
        public var series: [Datadog.MetricsQueryMetadata]?
        public var status: String?
        public var times: [JSON]?
        public var toDate: Int64?
        public var values: [JSON]?

        public init(
            error: String? = nil,
            fromDate: Int64? = nil,
            groupBy: [String]? = nil,
            message: String? = nil,
            query: String? = nil,
            resType: String? = nil,
            respVersion: Int64? = nil,
            series: [Datadog.MetricsQueryMetadata]? = nil,
            status: String? = nil,
            times: [JSON]? = nil,
            toDate: Int64? = nil,
            values: [JSON]? = nil
        ) {
            self.error = error
            self.fromDate = fromDate
            self.groupBy = groupBy
            self.message = message
            self.query = query
            self.resType = resType
            self.respVersion = respVersion
            self.series = series
            self.status = status
            self.times = times
            self.toDate = toDate
            self.values = values
        }
    }
}
