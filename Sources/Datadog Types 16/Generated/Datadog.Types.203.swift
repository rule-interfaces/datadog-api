public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseWatcherRelationships: Hashable, Sendable, JSON.Coded {
        public var user: Datadog.CaseWatcherUserRelationship

        public init(user: Datadog.CaseWatcherUserRelationship) {
            self.user = user
        }
    }
}
