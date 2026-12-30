public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var users: Datadog.RelationshipToUsers?

        public init(users: Datadog.RelationshipToUsers? = nil) {
            self.users = users
        }
    }
}
