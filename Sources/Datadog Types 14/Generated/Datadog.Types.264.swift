public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOTimeSliceQuery: Hashable, Sendable, JSON.Coded {
        public var formulas: [Datadog.SLOFormula]
        public var queries: [Datadog.FormulaAndFunctionMetricQueryDefinition]

        public init(formulas: [Datadog.SLOFormula], queries: [Datadog.FormulaAndFunctionMetricQueryDefinition]) {
            self.formulas = formulas
            self.queries = queries
        }
    }
}
