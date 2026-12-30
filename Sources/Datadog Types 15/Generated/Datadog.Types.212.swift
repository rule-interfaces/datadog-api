public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientRelationshipScopes: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserAuthorizedClientRelationshipScopeData]

        public init(data: [Datadog.UserAuthorizedClientRelationshipScopeData]) {
            self.data = data
        }
    }
}
