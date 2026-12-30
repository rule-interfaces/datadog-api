public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInvitationData: Hashable, Sendable, JSON.Coded {
        public var relationships: Datadog.UserInvitationRelationships
        public let type: Datadog.UserInvitationData.TypeValue

        public init(relationships: Datadog.UserInvitationRelationships) {
            self.relationships = relationships
            self.type = .userInvitations
        }

        private init(relationships: Datadog.UserInvitationRelationships, type: Datadog.UserInvitationData.TypeValue) {
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.UserInvitationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserInvitationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userInvitations = "user_invitations"
    }
}
