public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCountDefinitionWithBadEventsFormula: Hashable, Sendable, JSON.Coded {
        public var badEventsFormula: Datadog.SLOFormula
        public var goodEventsFormula: Datadog.SLOFormula
        public var queries: [Datadog.FormulaAndFunctionMetricQueryDefinition]

        public init(badEventsFormula: Datadog.SLOFormula, goodEventsFormula: Datadog.SLOFormula, queries: [Datadog.FormulaAndFunctionMetricQueryDefinition]) {
            self.badEventsFormula = badEventsFormula
            self.goodEventsFormula = goodEventsFormula
            self.queries = queries
        }
    }
}
