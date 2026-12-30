public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentTypeObject.TypeValue
        public var attributes: Datadog.IncidentTypeAttributes?
        public var relationships: Datadog.IncidentTypeRelationships?

        public init(id: String, attributes: Datadog.IncidentTypeAttributes? = nil, relationships: Datadog.IncidentTypeRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentTypes
        }

        private init(id: String, type: Datadog.IncidentTypeObject.TypeValue, attributes: Datadog.IncidentTypeAttributes?, relationships: Datadog.IncidentTypeRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentTypeObject.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTypeObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentTypes = "incident_types"
    }
}
