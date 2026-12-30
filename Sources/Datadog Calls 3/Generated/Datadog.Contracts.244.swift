public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.ProductAnalytics.Users {
    public struct FacetInfo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Users {
    public var facetInfo: Datadog.Path.V2.ProductAnalytics.Users.FacetInfo { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Users.FacetInfo {
    public func create(data: Datadog.FacetInfoRequestData? = nil) async throws(Datadog.Failure) -> Datadog.FacetInfoResponse {
        try await self.contract.v2.productAnalytics.users.facetInfo.create(DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Request.Create(data: data))
    }
}
