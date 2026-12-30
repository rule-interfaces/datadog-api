public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarFormulaRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var queries: [Datadog.ScalarQuery]
        public var to: Int64
        public var formulas: [Datadog.QueryFormula]?

        public init(from: Int64, queries: [Datadog.ScalarQuery], to: Int64, formulas: [Datadog.QueryFormula]? = nil) {
            self.from = from
            self.queries = queries
            self.to = to
            self.formulas = formulas
        }
    }
}
