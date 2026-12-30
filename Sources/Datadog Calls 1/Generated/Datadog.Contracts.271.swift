import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Deletion {
    public struct Product: Sendable {
        package let contract: DatadogContracts.API
        package let product: String
    }
}

extension Datadog.Path.V2.Deletion {
    public func product(_ product: String) -> Datadog.Path.V2.Deletion.Product { .init(contract: contract, product: product) }
}

extension Datadog.Path.V2.Deletion.Product {
    public func update(data: Datadog.CreateDataDeletionRequestBodyData) async throws(Datadog.Failure) -> Datadog.CreateDataDeletionResponseBody {
        try await self.contract.v2.deletion.data.update(product: self.product, DatadogContracts7.V2.Deletion.Data.Request.Update(data: data))
    }
}
