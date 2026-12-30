public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleRelationshipsPolicy: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RoutingRuleRelationshipsPolicyData?

        public init(data: Datadog.RoutingRuleRelationshipsPolicyData? = nil) {
            self.data = data
        }
    }
}
