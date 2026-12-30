public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleMeetConfigurationDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentGoogleMeetConfigurationDataAttributesRequest
        public var relationships: Datadog.IncidentGoogleMeetConfigurationRelationshipsRequest
        public let type: Datadog.IncidentGoogleMeetConfigurationDataRequest.TypeValue

        public init(attributes: Datadog.IncidentGoogleMeetConfigurationDataAttributesRequest, relationships: Datadog.IncidentGoogleMeetConfigurationRelationshipsRequest) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .googleMeetConfigurations
        }

        private init(
            attributes: Datadog.IncidentGoogleMeetConfigurationDataAttributesRequest,
            relationships: Datadog.IncidentGoogleMeetConfigurationRelationshipsRequest,
            type: Datadog.IncidentGoogleMeetConfigurationDataRequest.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentGoogleMeetConfigurationDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentGoogleMeetConfigurationDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleMeetConfigurations = "google_meet_configurations"
    }
}
