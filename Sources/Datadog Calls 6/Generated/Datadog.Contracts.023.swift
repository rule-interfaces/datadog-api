public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.Provider {
    public struct ModelPricing: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Provider {
    public var modelPricing: Datadog.Path.V2.Provider.ModelPricing { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Provider.ModelPricing {
    public func get(canonical: String) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse {
        try await self.contract.v2.providers.modelPricing.get(id: self.id, DatadogContracts16.V2.Providers.ModelPricing.Request.GetQuery(canonical: canonical))
    }

    public func replace(canonical: String, data: Datadog.AiGatewayModelPricingRequestData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse {
        try await self.contract.v2.providers.modelPricing.replace(
            id: self.id,
            DatadogContracts16.V2.Providers.ModelPricing.Request.ReplaceQuery(canonical: canonical),
            DatadogContracts16.V2.Providers.ModelPricing.Request.Replace(data: data)
        )
    }

    public func delete(canonical: String) async throws(Datadog.Failure) {
        try await self.contract.v2.providers.modelPricing.delete(id: self.id, DatadogContracts16.V2.Providers.ModelPricing.Request.DeleteQuery(canonical: canonical))
    }
}
