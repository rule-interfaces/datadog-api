public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var formulas: [Datadog.CommitmentsQueryDefinitionFormula]
        public var queries: [Datadog.CommitmentsQueryDefinitionQuery]

        public init(formulas: [Datadog.CommitmentsQueryDefinitionFormula], queries: [Datadog.CommitmentsQueryDefinitionQuery]) {
            self.formulas = formulas
            self.queries = queries
        }
    }
}
