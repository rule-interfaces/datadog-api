import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_10

extension Datadog.Path.V2.Cost.TagMetadata {
    public struct Currency: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.TagMetadata {
    public var currency: Datadog.Path.V2.Cost.TagMetadata.Currency { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagMetadata.Currency {
    public func list(filterMonth: String, filterProvider: String? = nil) async throws(Datadog.Failure) -> Datadog.CostCurrencyResponse {
        try await self.contract.v2.cost.tagMetadata.currency.list(DatadogContracts2.V2.Cost.TagMetadata.Currency.Request.ListQuery(filterMonth: filterMonth, filterProvider: filterProvider))
    }
}
