public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesDataRelationshipsRulesDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamRoutingRulesDataRelationshipsRulesDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .teamRoutingRules
        }

        private init(id: String, type: Datadog.TeamRoutingRulesDataRelationshipsRulesDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamRoutingRulesDataRelationshipsRulesDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamRoutingRulesDataRelationshipsRulesDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamRoutingRules = "team_routing_rules"
    }
}
