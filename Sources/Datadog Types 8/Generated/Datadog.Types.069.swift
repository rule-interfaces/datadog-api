public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var formulas: [JSON]
        public var queries: [JSON]
        @Rest
        public var additional: [String: JSON]

        public init(formulas: [JSON], queries: [JSON], additional: [String: JSON] = [:]) {
            self.formulas = formulas
            self.queries = queries
            self.additional = additional
        }
    }
}
