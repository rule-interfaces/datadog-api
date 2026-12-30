public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelGroupAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelGroupResource.TypeValue

        public init(attributes: Datadog.AiGatewayModelGroupAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelGroups
        }

        private init(attributes: Datadog.AiGatewayModelGroupAttributes, id: String, type: Datadog.AiGatewayModelGroupResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelGroupResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelGroupResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelGroups = "model-groups"
    }
}
