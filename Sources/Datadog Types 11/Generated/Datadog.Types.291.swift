public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionEventQueryGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var limit: Int64?
        public var sort: Datadog.FormulaAndFunctionEventQueryGroupBySort?

        public init(facet: String, limit: Int64? = nil, sort: Datadog.FormulaAndFunctionEventQueryGroupBySort? = nil) {
            self.facet = facet
            self.limit = limit
            self.sort = sort
        }
    }
}
