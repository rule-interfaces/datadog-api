public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderModelsRelationship: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayModelCatalogEntryIdentifier]

        public init(data: [Datadog.AiGatewayModelCatalogEntryIdentifier]) {
            self.data = data
        }
    }
}
