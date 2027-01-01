public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DerivedMetricDefinition: Hashable, Sendable, JSON.Coded {
        public var formula: String
        public var queries: [Datadog.DerivedMetricQuery]

        public init(formula: String, queries: [Datadog.DerivedMetricQuery]) {
            self.formula = formula
            self.queries = queries
        }
    }
}
