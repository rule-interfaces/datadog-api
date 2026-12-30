import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationRelationshipsDelegatedUserData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData.TypeValue.googleChatDelegatedUser)
        public let type: Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .googleChatDelegatedUser
        }

        private init(type: Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatDelegatedUser = "google-chat-delegated-user"
    }
}
