public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOListWidgetQuery: Hashable, Sendable, JSON.Coded {
        public var queryString: String
        public var limit: Int64?
        public var sort: [Datadog.WidgetFieldSort]?

        public init(queryString: String, limit: Int64? = nil, sort: [Datadog.WidgetFieldSort]? = nil) {
            self.queryString = queryString
            self.limit = limit
            self.sort = sort
        }
    }
}
