public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRelationships: Hashable, Sendable, JSON.Coded {
        public var roles: Datadog.RelationshipToRoles?

        public init(roles: Datadog.RelationshipToRoles? = nil) {
            self.roles = roles
        }
    }
}
