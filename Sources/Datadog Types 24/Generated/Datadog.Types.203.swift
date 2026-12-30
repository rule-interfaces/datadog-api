public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var rules: [Datadog.TeamRoutingRulesRequestRule]?
        public var transformations: [Datadog.RoutingRuleTransformation]?

        public init(rules: [Datadog.TeamRoutingRulesRequestRule]? = nil, transformations: [Datadog.RoutingRuleTransformation]? = nil) {
            self.rules = rules
            self.transformations = transformations
        }
    }
}
