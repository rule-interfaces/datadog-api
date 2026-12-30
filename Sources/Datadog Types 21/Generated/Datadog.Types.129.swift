public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactFieldDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentImpactFieldDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentImpactFieldDataResponse.TypeValue
        public var relationships: Datadog.IncidentImpactFieldRelationships?

        public init(attributes: Datadog.IncidentImpactFieldDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.IncidentImpactFieldRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .impactFields
        }

        private init(
            attributes: Datadog.IncidentImpactFieldDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentImpactFieldDataResponse.TypeValue,
            relationships: Datadog.IncidentImpactFieldRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentImpactFieldDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentImpactFieldDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case impactFields = "impact_fields"
    }
}
