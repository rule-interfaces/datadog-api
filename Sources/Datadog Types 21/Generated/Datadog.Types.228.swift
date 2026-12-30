import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metric: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.Metric.TypeValue.metrics)
        public let type: Datadog.Metric.TypeValue
        public var id: String?
        public var relationships: Datadog.MetricRelationships?

        public init(id: String? = nil, relationships: Datadog.MetricRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .metrics
        }

        private init(type: Datadog.Metric.TypeValue, id: String?, relationships: Datadog.MetricRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.Metric.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Metric {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
