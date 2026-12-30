public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleReplaceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRoutingRuleReplaceAttributes
        public var id: String
        public let type: Datadog.AiGatewayRoutingRuleReplaceData.TypeValue

        public init(attributes: Datadog.AiGatewayRoutingRuleReplaceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .routingRules
        }

        private init(attributes: Datadog.AiGatewayRoutingRuleReplaceAttributes, id: String, type: Datadog.AiGatewayRoutingRuleReplaceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRoutingRuleReplaceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRoutingRuleReplaceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case routingRules = "routing-rules"
    }
}
