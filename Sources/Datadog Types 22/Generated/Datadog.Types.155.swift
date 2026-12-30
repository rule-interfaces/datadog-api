public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TeamRoutingRulesData.TypeValue
        public var attributes: Datadog.TeamRoutingRulesDataAttributes?
        public var id: String?
        public var relationships: Datadog.TeamRoutingRulesDataRelationships?

        public init(attributes: Datadog.TeamRoutingRulesDataAttributes? = nil, id: String? = nil, relationships: Datadog.TeamRoutingRulesDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .teamRoutingRules
        }

        private init(type: Datadog.TeamRoutingRulesData.TypeValue, attributes: Datadog.TeamRoutingRulesDataAttributes?, id: String?, relationships: Datadog.TeamRoutingRulesDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamRoutingRulesData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamRoutingRulesData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamRoutingRules = "team_routing_rules"
    }
}
