public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRoutingRuleCreateAttributes
        public let type: Datadog.AiGatewayRoutingRuleCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayRoutingRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .routingRules
        }

        private init(attributes: Datadog.AiGatewayRoutingRuleCreateAttributes, type: Datadog.AiGatewayRoutingRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRoutingRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRoutingRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case routingRules = "routing-rules"
    }
}
