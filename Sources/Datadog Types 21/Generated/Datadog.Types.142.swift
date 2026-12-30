public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentImpactResponseData.TypeValue
        public var attributes: Datadog.IncidentImpactAttributes?
        public var relationships: Datadog.IncidentImpactRelationships?

        public init(id: String, attributes: Datadog.IncidentImpactAttributes? = nil, relationships: Datadog.IncidentImpactRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentImpacts
        }

        private init(id: String, type: Datadog.IncidentImpactResponseData.TypeValue, attributes: Datadog.IncidentImpactAttributes?, relationships: Datadog.IncidentImpactRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentImpactResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImpactResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentImpacts = "incident_impacts"
    }
}
