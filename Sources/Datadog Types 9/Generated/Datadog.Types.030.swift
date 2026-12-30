public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelUpdateAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelUpdateData.TypeValue

        public init(attributes: Datadog.AiGatewayModelUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelCatalogEntries
        }

        private init(attributes: Datadog.AiGatewayModelUpdateAttributes, id: String, type: Datadog.AiGatewayModelUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelCatalogEntries = "model-catalog-entries"
    }
}
