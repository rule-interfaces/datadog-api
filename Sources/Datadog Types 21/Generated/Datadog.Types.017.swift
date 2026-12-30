public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentGoogleChatConfigurationDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentGoogleChatConfigurationDataAttributesRequest
        public var relationships: Datadog.IncidentGoogleChatConfigurationRelationshipsRequest
        public let type: Datadog.IncidentGoogleChatConfigurationDataRequest.TypeValue

        public init(attributes: Datadog.IncidentGoogleChatConfigurationDataAttributesRequest, relationships: Datadog.IncidentGoogleChatConfigurationRelationshipsRequest) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .googleChatConfigurations
        }

        private init(
            attributes: Datadog.IncidentGoogleChatConfigurationDataAttributesRequest,
            relationships: Datadog.IncidentGoogleChatConfigurationRelationshipsRequest,
            type: Datadog.IncidentGoogleChatConfigurationDataRequest.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentGoogleChatConfigurationDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentGoogleChatConfigurationDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatConfigurations = "google_chat_configurations"
    }
}
