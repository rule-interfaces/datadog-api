public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics.Accounts {
    public struct FacetInfo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Accounts {
    public var facetInfo: Datadog.Path.V2.ProductAnalytics.Accounts.FacetInfo { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Accounts.FacetInfo {
    public func create(data: Datadog.FacetInfoRequestData? = nil) async throws(Datadog.Failure) -> Datadog.FacetInfoResponse {
        try await self.contract.v2.productAnalytics.accounts.facetInfo.create(DatadogContracts16.V2.ProductAnalytics.Accounts.FacetInfo.Request.Create(data: data))
    }
}
