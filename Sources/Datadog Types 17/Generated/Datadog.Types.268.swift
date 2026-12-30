public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedMetricRelationships: Hashable, Sendable, JSON.Coded {
        public var generatedMetricAttributes: Datadog.GeneratedMetricAttributesRelationship?

        public init(generatedMetricAttributes: Datadog.GeneratedMetricAttributesRelationship? = nil) {
            self.generatedMetricAttributes = generatedMetricAttributes
        }
    }
}
