public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleRelationships: Hashable, Sendable, JSON.Coded {
        public var policy: Datadog.RoutingRuleRelationshipsPolicy?

        public init(policy: Datadog.RoutingRuleRelationshipsPolicy? = nil) {
            self.policy = policy
        }
    }
}
