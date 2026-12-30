public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionEventQueryGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var limit: Int64?
        public var sort: Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort?
        public var source: String?

        public init(facet: String, limit: Int64? = nil, sort: Datadog.MonitorFormulaAndFunctionEventQueryGroupBySort? = nil, source: String? = nil) {
            self.facet = facet
            self.limit = limit
            self.sort = sort
            self.source = source
        }
    }
}
