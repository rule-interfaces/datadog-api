public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentOrgSettingsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentOrgSettingsDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentOrgSettingsDataResponse.TypeValue
        public var relationships: Datadog.IncidentOrgSettingsRelationships?

        public init(attributes: Datadog.IncidentOrgSettingsDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.IncidentOrgSettingsRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentOrgSettings
        }

        private init(
            attributes: Datadog.IncidentOrgSettingsDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentOrgSettingsDataResponse.TypeValue,
            relationships: Datadog.IncidentOrgSettingsRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentOrgSettingsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentOrgSettingsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentOrgSettings = "incident_org_settings"
    }
}
