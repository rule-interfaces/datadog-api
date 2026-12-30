public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationRelationshipsDelegatedUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData?

        public init(data: Datadog.GoogleChatOrganizationRelationshipsDelegatedUserData? = nil) {
            self.data = data
        }
    }
}
