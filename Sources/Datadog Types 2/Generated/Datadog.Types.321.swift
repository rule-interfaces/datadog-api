public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsQueryDefinitionFormula: Hashable, Sendable, JSON.Coded {
        public var formula: String
        public var id: String

        public init(formula: String, id: String) {
            self.formula = formula
            self.id = id
        }
    }
}
