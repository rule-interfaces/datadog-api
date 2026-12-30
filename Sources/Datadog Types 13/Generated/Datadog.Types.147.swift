public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryFormula: Hashable, Sendable, JSON.Coded {
        public var formula: String
        public var limit: Datadog.FormulaLimit?

        public init(formula: String, limit: Datadog.FormulaLimit? = nil) {
            self.formula = formula
            self.limit = limit
        }
    }
}
