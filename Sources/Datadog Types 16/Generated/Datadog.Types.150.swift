public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DerivedMetricAttributes: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.DerivedMetricDefinition

        public init(definition: Datadog.DerivedMetricDefinition) {
            self.definition = definition
        }
    }
}
