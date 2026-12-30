public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleEscalationPolicyActionSupportHours: Hashable, Sendable, JSON.Coded {
        public var timeZone: String
        public var restrictions: [Datadog.TimeRestriction]?

        public init(timeZone: String, restrictions: [Datadog.TimeRestriction]? = nil) {
            self.timeZone = timeZone
            self.restrictions = restrictions
        }
    }
}
