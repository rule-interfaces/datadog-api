public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Operations {
    public struct StrongLinks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Operations {
    public var strongLinks: Datadog.Path.V2.Rum.Operations.StrongLinks { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Operations.StrongLinks {
    public func list(
        operationId: String? = nil,
        featureId: String? = nil,
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.RUMOperationStrongLinksListResponse {
        try await self.contract.v2.rum.operations.strongLinks.list(
            DatadogContracts10.V2.Rum.Operations.StrongLinks.Request.ListQuery(operationId: operationId, featureId: featureId, pageOffset: pageOffset, pageLimit: pageLimit)
        )
    }

    public func create(data: Datadog.RUMOperationStrongLinkCreateRequestData) async throws(Datadog.Failure) -> Datadog.RUMOperationStrongLinkResponse {
        try await self.contract.v2.rum.operations.strongLinks.create(DatadogContracts10.V2.Rum.Operations.StrongLinks.Request.Create(data: data))
    }
}
