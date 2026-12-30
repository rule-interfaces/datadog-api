public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientRelationshipUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserAuthorizedClientRelationshipUserData

        public init(data: Datadog.UserAuthorizedClientRelationshipUserData) {
            self.data = data
        }
    }
}
