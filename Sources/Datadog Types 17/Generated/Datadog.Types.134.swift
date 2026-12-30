public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponderRelationshipsRequest: Hashable, Sendable, JSON.Coded {
        public var user: Datadog.IncidentResponderUserRelationship

        public init(user: Datadog.IncidentResponderUserRelationship) {
            self.user = user
        }
    }
}
