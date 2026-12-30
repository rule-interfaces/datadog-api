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
    public struct IncidentGoogleChatConfigurationDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentGoogleChatConfigurationDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentGoogleChatConfigurationDataResponse.TypeValue
        public var relationships: Datadog.IncidentGoogleChatConfigurationRelationships?

        public init(
            attributes: Datadog.IncidentGoogleChatConfigurationDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentGoogleChatConfigurationRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .googleChatConfigurations
        }

        private init(
            attributes: Datadog.IncidentGoogleChatConfigurationDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentGoogleChatConfigurationDataResponse.TypeValue,
            relationships: Datadog.IncidentGoogleChatConfigurationRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentGoogleChatConfigurationDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentGoogleChatConfigurationDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatConfigurations = "google_chat_configurations"
    }
}
