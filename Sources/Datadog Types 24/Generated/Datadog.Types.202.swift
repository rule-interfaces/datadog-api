public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRule: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RoutingRule.TypeValue
        public var attributes: Datadog.RoutingRuleAttributes?
        public var id: String?
        public var relationships: Datadog.RoutingRuleRelationships?

        public init(attributes: Datadog.RoutingRuleAttributes? = nil, id: String? = nil, relationships: Datadog.RoutingRuleRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .teamRoutingRules
        }

        private init(type: Datadog.RoutingRule.TypeValue, attributes: Datadog.RoutingRuleAttributes?, id: String?, relationships: Datadog.RoutingRuleRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.RoutingRule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamRoutingRules = "team_routing_rules"
    }
}
