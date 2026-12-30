public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRoutingRuleAttributes
        public var id: String
        public let type: Datadog.AiGatewayRoutingRuleResource.TypeValue

        public init(attributes: Datadog.AiGatewayRoutingRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .routingRules
        }

        private init(attributes: Datadog.AiGatewayRoutingRuleAttributes, id: String, type: Datadog.AiGatewayRoutingRuleResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRoutingRuleResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRoutingRuleResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case routingRules = "routing-rules"
    }
}
