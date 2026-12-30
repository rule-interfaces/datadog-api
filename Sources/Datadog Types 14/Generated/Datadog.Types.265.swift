public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCountDefinitionWithTotalEventsFormula: Hashable, Sendable, JSON.Coded {
        public var goodEventsFormula: Datadog.SLOFormula
        public var queries: [Datadog.FormulaAndFunctionMetricQueryDefinition]
        public var totalEventsFormula: Datadog.SLOFormula

        public init(goodEventsFormula: Datadog.SLOFormula, queries: [Datadog.FormulaAndFunctionMetricQueryDefinition], totalEventsFormula: Datadog.SLOFormula) {
            self.goodEventsFormula = goodEventsFormula
            self.queries = queries
            self.totalEventsFormula = totalEventsFormula
        }
    }
}
