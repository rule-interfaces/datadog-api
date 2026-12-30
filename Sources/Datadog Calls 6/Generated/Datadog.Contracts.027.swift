public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.Provider.ModelStep {
    public struct Pricing: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
        package let canonical: String
    }
}

extension Datadog.Path.V2.Provider.ModelStep {
    public var pricing: Datadog.Path.V2.Provider.ModelStep.Pricing { .init(contract: contract, id: id, canonical: canonical) }
}

extension Datadog.Path.V2.Provider.ModelStep.Pricing {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse { try await self.contract.v2.providers.models.pricing.get(id: self.id, canonical: self.canonical) }

    public func replace(data: Datadog.AiGatewayModelPricingRequestData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse {
        try await self.contract.v2.providers.models.pricing.replace(id: self.id, canonical: self.canonical, DatadogContracts16.V2.Providers.Models.Pricing.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.providers.models.pricing.delete(id: self.id, canonical: self.canonical) }
}
