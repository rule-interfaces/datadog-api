public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentUpdateData.TypeValue
        public var attributes: Datadog.IncidentUpdateAttributes?
        public var relationships: Datadog.IncidentUpdateRelationships?

        public init(id: String, attributes: Datadog.IncidentUpdateAttributes? = nil, relationships: Datadog.IncidentUpdateRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidents
        }

        private init(id: String, type: Datadog.IncidentUpdateData.TypeValue, attributes: Datadog.IncidentUpdateAttributes?, relationships: Datadog.IncidentUpdateRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidents
    }
}
