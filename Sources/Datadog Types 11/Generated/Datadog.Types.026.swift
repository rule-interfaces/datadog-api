public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleMeetConfigurationPatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentGoogleMeetConfigurationPatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentGoogleMeetConfigurationPatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentGoogleMeetConfigurationPatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .googleMeetConfigurations
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentGoogleMeetConfigurationPatchDataRequest.TypeValue,
            attributes: Datadog.IncidentGoogleMeetConfigurationPatchDataAttributesRequest?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentGoogleMeetConfigurationPatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentGoogleMeetConfigurationPatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleMeetConfigurations = "google_meet_configurations"
    }
}
