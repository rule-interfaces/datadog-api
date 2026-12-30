public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelCreateAttributes
        public let type: Datadog.AiGatewayModelCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayModelCreateAttributes) {
            self.attributes = attributes
            self.type = .modelCatalogEntries
        }

        private init(attributes: Datadog.AiGatewayModelCreateAttributes, type: Datadog.AiGatewayModelCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelCatalogEntries = "model-catalog-entries"
    }
}
