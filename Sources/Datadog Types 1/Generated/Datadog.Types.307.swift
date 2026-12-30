public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCatalogEntryIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AiGatewayModelCatalogEntryIdentifier.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .modelCatalogEntries
        }

        private init(id: String, type: Datadog.AiGatewayModelCatalogEntryIdentifier.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayModelCatalogEntryIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayModelCatalogEntryIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelCatalogEntries = "model-catalog-entries"
    }
}
