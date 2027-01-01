public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Operations {
    public struct StrongLink: Sendable {
        package let contract: DatadogContracts.API
        package let rumOperationId: String
        package let featureId: String
    }
}

extension Datadog.Path.V2.Rum.Operations {
    public func strongLink(_ rumOperationId: String, _ featureId: String) -> Datadog.Path.V2.Rum.Operations.StrongLink {
        .init(contract: contract, rumOperationId: rumOperationId, featureId: featureId)
    }
}

extension Datadog.Path.V2.Rum.Operations.StrongLink {
    public func replace(data: Datadog.RUMOperationStrongLinkUpdateRequestData) async throws(Datadog.Failure) -> Datadog.RUMOperationStrongLinkResponse {
        try await self.contract.v2.rum.operations.strongLinks.replace(
            rumOperationId: self.rumOperationId,
            featureId: self.featureId,
            DatadogContracts10.V2.Rum.Operations.StrongLinks.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.operations.strongLinks.delete(rumOperationId: self.rumOperationId, featureId: self.featureId) }
}
