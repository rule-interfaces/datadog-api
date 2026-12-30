public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelGroupCreateAttributes
        public let type: Datadog.AiGatewayModelGroupCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayModelGroupCreateAttributes) {
            self.attributes = attributes
            self.type = .modelGroups
        }

        private init(attributes: Datadog.AiGatewayModelGroupCreateAttributes, type: Datadog.AiGatewayModelGroupCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelGroupCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelGroupCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelGroups = "model-groups"
    }
}
