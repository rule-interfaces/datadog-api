public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelsBulkCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelsBulkCreateAttributes
        public let type: Datadog.AiGatewayModelsBulkCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayModelsBulkCreateAttributes) {
            self.attributes = attributes
            self.type = .modelCatalogEntries
        }

        private init(attributes: Datadog.AiGatewayModelsBulkCreateAttributes, type: Datadog.AiGatewayModelsBulkCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelsBulkCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelsBulkCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelCatalogEntries = "model-catalog-entries"
    }
}
