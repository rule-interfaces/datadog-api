public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageTeamRoutingRuleRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OnCallPageTeamRoutingRuleRelationshipData?

        public init(data: Datadog.OnCallPageTeamRoutingRuleRelationshipData? = nil) {
            self.data = data
        }
    }
}
