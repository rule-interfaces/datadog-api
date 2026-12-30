import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Dem.Journeys {
    public struct Variant: Sendable {
        package let contract: DatadogContracts.API
        package let variantId: String
    }
}

extension Datadog.Path.V2.Dem.Journeys {
    public func variant(_ variantId: String) -> Datadog.Path.V2.Dem.Journeys.Variant { .init(contract: contract, variantId: variantId) }
}

extension Datadog.Path.V2.Dem.Journeys.Variant {
    public func replace(data: Datadog.DemVariantRequestData) async throws(Datadog.Failure) -> Datadog.DemVariantResponse {
        try await self.contract.v2.dem.journeys.variants.replace(variantId: self.variantId, DatadogContracts7.V2.Dem.Journeys.Variants.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.dem.journeys.variants.delete(variantId: self.variantId) }
}
