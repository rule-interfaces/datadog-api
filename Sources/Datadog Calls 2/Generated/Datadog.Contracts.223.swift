public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_22

extension Datadog.Path.V2.Integration.Oci {
    public struct Products: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Oci {
    public var products: Datadog.Path.V2.Integration.Oci.Products { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Oci.Products {
    public func list(productKeys: String) async throws(Datadog.Failure) -> Datadog.TenancyProductsList {
        try await self.contract.v2.integration.oci.products.list(DatadogContracts12.V2.Integration.Oci.Products.Request.ListQuery(productKeys: productKeys))
    }
}
