public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRules: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamRoutingRulesData?
        public var included: [Datadog.RoutingRule]?

        public init(data: Datadog.TeamRoutingRulesData? = nil, included: [Datadog.RoutingRule]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
