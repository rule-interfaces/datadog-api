public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelsByCanonicalResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelsByCanonicalAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelsByCanonicalResource.TypeValue

        public init(attributes: Datadog.AiGatewayModelsByCanonicalAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelsByCanonical
        }

        private init(attributes: Datadog.AiGatewayModelsByCanonicalAttributes, id: String, type: Datadog.AiGatewayModelsByCanonicalResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelsByCanonicalResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelsByCanonicalResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelsByCanonical = "models-by-canonical"
    }
}
