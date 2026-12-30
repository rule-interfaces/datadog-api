import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GoogleChatOrganizationData.TypeValue.googleChatOrganization)
        public let type: Datadog.GoogleChatOrganizationData.TypeValue
        public var attributes: Datadog.GoogleChatOrganizationAttributes?
        public var id: String?
        public var relationships: Datadog.GoogleChatOrganizationRelationships?

        public init(attributes: Datadog.GoogleChatOrganizationAttributes? = nil, id: String? = nil, relationships: Datadog.GoogleChatOrganizationRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .googleChatOrganization
        }

        private init(
            type: Datadog.GoogleChatOrganizationData.TypeValue,
            attributes: Datadog.GoogleChatOrganizationAttributes?,
            id: String?,
            relationships: Datadog.GoogleChatOrganizationRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.GoogleChatOrganizationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatOrganizationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatOrganization = "google-chat-organization"
    }
}
