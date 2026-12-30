public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactFieldDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentImpactFieldDataAttributesRequest
        public var relationships: Datadog.IncidentImpactFieldRelationshipsRequest
        public let type: Datadog.IncidentImpactFieldDataRequest.TypeValue

        public init(attributes: Datadog.IncidentImpactFieldDataAttributesRequest, relationships: Datadog.IncidentImpactFieldRelationshipsRequest) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .impactFields
        }

        private init(
            attributes: Datadog.IncidentImpactFieldDataAttributesRequest,
            relationships: Datadog.IncidentImpactFieldRelationshipsRequest,
            type: Datadog.IncidentImpactFieldDataRequest.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentImpactFieldDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImpactFieldDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case impactFields = "impact_fields"
    }
}
