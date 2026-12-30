import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfiguration: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricTagConfiguration.TypeValue.manageTags)
        public let type: Datadog.MetricTagConfiguration.TypeValue
        public var attributes: Datadog.MetricTagConfigurationAttributes?
        public var id: String?
        public var relationships: Datadog.MetricRelationships?

        public init(attributes: Datadog.MetricTagConfigurationAttributes? = nil, id: String? = nil, relationships: Datadog.MetricRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .manageTags
        }

        private init(type: Datadog.MetricTagConfiguration.TypeValue, attributes: Datadog.MetricTagConfigurationAttributes?, id: String?, relationships: Datadog.MetricRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.MetricTagConfiguration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagConfiguration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manageTags = "manage_tags"
    }
}
