public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleChatConfigurationPatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentGoogleChatConfigurationPatchDataRequest.TypeValue
        public var attributes: Datadog.IncidentGoogleChatConfigurationPatchDataAttributesRequest?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentGoogleChatConfigurationPatchDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .googleChatConfigurations
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentGoogleChatConfigurationPatchDataRequest.TypeValue,
            attributes: Datadog.IncidentGoogleChatConfigurationPatchDataAttributesRequest?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentGoogleChatConfigurationPatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentGoogleChatConfigurationPatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatConfigurations = "google_chat_configurations"
    }
}
