public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCatalogEntryResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayModelCatalogEntryAttributes
        public var id: String
        public let type: Datadog.AiGatewayModelCatalogEntryResource.TypeValue

        @inline(never)
        public init(attributes: Datadog.AiGatewayModelCatalogEntryAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .modelCatalogEntries
        }

        private init(attributes: Datadog.AiGatewayModelCatalogEntryAttributes, id: String, type: Datadog.AiGatewayModelCatalogEntryResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelCatalogEntryResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelCatalogEntryResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelCatalogEntries = "model-catalog-entries"
    }
}
