public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23
public import IETF_RFC_3339

extension Datadog.Path.V2.ProductCatalog {
    public struct Skus: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductCatalog {
    public var skus: Datadog.Path.V2.ProductCatalog.Skus { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductCatalog.Skus {
    public func list(asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) async throws(Datadog.Failure) -> Datadog.ProductCatalogSKUsResponse {
        try await self.contract.v2.productCatalog.skus.list(DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery(asOfDate: asOfDate))
    }
}
