public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedMetric: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.GeneratedMetric.TypeValue
        public var relationships: Datadog.GeneratedMetricRelationships?

        public init(id: String, relationships: Datadog.GeneratedMetricRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .generatedMetric
        }

        private init(id: String, type: Datadog.GeneratedMetric.TypeValue, relationships: Datadog.GeneratedMetricRelationships?) {
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.GeneratedMetric.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GeneratedMetric {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generatedMetric = "generated_metric"
    }
}
