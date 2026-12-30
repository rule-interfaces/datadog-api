import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInvitationResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UserInvitationResponseData.TypeValue.userInvitations)
        public let type: Datadog.UserInvitationResponseData.TypeValue
        public var attributes: Datadog.UserInvitationDataAttributes?
        public var id: String?
        public var relationships: Datadog.UserInvitationRelationships?

        public init(attributes: Datadog.UserInvitationDataAttributes? = nil, id: String? = nil, relationships: Datadog.UserInvitationRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .userInvitations
        }

        private init(type: Datadog.UserInvitationResponseData.TypeValue, attributes: Datadog.UserInvitationDataAttributes?, id: String?, relationships: Datadog.UserInvitationRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.UserInvitationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserInvitationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userInvitations = "user_invitations"
    }
}
