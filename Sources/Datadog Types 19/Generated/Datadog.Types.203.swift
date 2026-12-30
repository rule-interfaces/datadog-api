public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesDataAttributes: Hashable, Sendable, JSON.Coded {
        public var transformations: [Datadog.RoutingRuleTransformation]?

        public init(transformations: [Datadog.RoutingRuleTransformation]? = nil) {
            self.transformations = transformations
        }
    }
}
