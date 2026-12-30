public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoutingRulesRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TeamRoutingRulesRequestData.TypeValue
        public var attributes: Datadog.TeamRoutingRulesRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.TeamRoutingRulesRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .teamRoutingRules
        }

        private init(type: Datadog.TeamRoutingRulesRequestData.TypeValue, attributes: Datadog.TeamRoutingRulesRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TeamRoutingRulesRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamRoutingRulesRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamRoutingRules = "team_routing_rules"
    }
}
