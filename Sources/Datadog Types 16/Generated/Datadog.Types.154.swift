public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOverrideRequestRelationships: Hashable, Sendable, JSON.Coded {
        public var overriddenUser: Datadog.OverrideRelationshipsUser?
        public var user: Datadog.OverrideRelationshipsUser?

        public init(overriddenUser: Datadog.OverrideRelationshipsUser? = nil, user: Datadog.OverrideRelationshipsUser? = nil) {
            self.overriddenUser = overriddenUser
            self.user = user
        }
    }
}
