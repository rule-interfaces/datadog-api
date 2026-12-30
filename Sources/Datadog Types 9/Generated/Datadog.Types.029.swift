public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelGroupUpdateAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelGroupUpdateData.TypeValue

        public init(attributes: Datadog.AiGatewayModelGroupUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelGroups
        }

        private init(attributes: Datadog.AiGatewayModelGroupUpdateAttributes, id: String, type: Datadog.AiGatewayModelGroupUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelGroupUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelGroupUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelGroups = "model-groups"
    }
}
