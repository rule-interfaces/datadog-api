public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationFormula: Hashable, Sendable, JSON.Coded {
        public var formula: String
        public var limit: Datadog.TimeseriesAnomalyInvestigationFormulaLimit?

        public init(formula: String, limit: Datadog.TimeseriesAnomalyInvestigationFormulaLimit? = nil) {
            self.formula = formula
            self.limit = limit
        }
    }
}
