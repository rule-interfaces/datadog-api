public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationRelationships: Hashable, Sendable, JSON.Coded {
        public var delegatedUser: Datadog.GoogleChatOrganizationRelationshipsDelegatedUser?

        public init(delegatedUser: Datadog.GoogleChatOrganizationRelationshipsDelegatedUser? = nil) {
            self.delegatedUser = delegatedUser
        }
    }
}
