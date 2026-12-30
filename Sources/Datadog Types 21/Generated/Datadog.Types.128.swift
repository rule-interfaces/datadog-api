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
    public struct IncidentGoogleMeetConfigurationDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentGoogleMeetConfigurationDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentGoogleMeetConfigurationDataResponse.TypeValue
        public var relationships: Datadog.IncidentGoogleMeetConfigurationRelationships?

        public init(
            attributes: Datadog.IncidentGoogleMeetConfigurationDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentGoogleMeetConfigurationRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .googleMeetConfigurations
        }

        private init(
            attributes: Datadog.IncidentGoogleMeetConfigurationDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentGoogleMeetConfigurationDataResponse.TypeValue,
            relationships: Datadog.IncidentGoogleMeetConfigurationRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentGoogleMeetConfigurationDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentGoogleMeetConfigurationDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleMeetConfigurations = "google_meet_configurations"
    }
}
