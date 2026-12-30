public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCatalogEntryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelCatalogEntryResource

        @inline(never)
        public init(data: Datadog.AiGatewayModelCatalogEntryResource) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCatalogEntryListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayModelCatalogEntryResource]

        public init(data: [Datadog.AiGatewayModelCatalogEntryResource]) {
            self.data = data
        }
    }
}
