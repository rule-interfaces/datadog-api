public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInvitationRelationships: Hashable, Sendable, JSON.Coded {
        public var user: Datadog.RelationshipToUser

        public init(user: Datadog.RelationshipToUser) {
            self.user = user
        }
    }
}
