public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayProviderResource
        public var included: [Datadog.AiGatewayModelCatalogEntryResource]?

        public init(data: Datadog.AiGatewayProviderResource, included: [Datadog.AiGatewayModelCatalogEntryResource]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
