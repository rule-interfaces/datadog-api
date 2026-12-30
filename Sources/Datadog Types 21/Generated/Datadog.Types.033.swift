public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentCreateAttributes
        public let type: Datadog.IncidentCreateData.TypeValue
        public var relationships: Datadog.IncidentCreateRelationships?

        public init(attributes: Datadog.IncidentCreateAttributes, relationships: Datadog.IncidentCreateRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidents
        }

        private init(attributes: Datadog.IncidentCreateAttributes, type: Datadog.IncidentCreateData.TypeValue, relationships: Datadog.IncidentCreateRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
