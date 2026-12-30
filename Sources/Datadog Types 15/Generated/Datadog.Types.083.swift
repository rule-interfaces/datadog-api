public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var denominatorQuery: Datadog.UnitCostQueryDefinition
        public var name: String
        public var numeratorQuery: Datadog.UnitCostQueryDefinition
        public var unitLabel: String
        public var description: String?

        public init(denominatorQuery: Datadog.UnitCostQueryDefinition, name: String, numeratorQuery: Datadog.UnitCostQueryDefinition, unitLabel: String, description: String? = nil) {
            self.denominatorQuery = denominatorQuery
            self.name = name
            self.numeratorQuery = numeratorQuery
            self.unitLabel = unitLabel
            self.description = description
        }
    }
}
