public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_24

extension Datadog.Path.V2.Rum {
    public struct RumOperation: Sendable {
        package let contract: DatadogContracts.API
        package let rumOperationId: String
    }
}

extension Datadog.Path.V2.Rum {
    public func rumOperation(_ rumOperationId: String) -> Datadog.Path.V2.Rum.RumOperation { .init(contract: contract, rumOperationId: rumOperationId) }
}

extension Datadog.Path.V2.Rum.RumOperation {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMOperationResponse { try await self.contract.v2.rum.operations.get(rumOperationId: self.rumOperationId) }

    public func replace(data: Datadog.RUMOperationUpdateRequestData) async throws(Datadog.Failure) -> Datadog.RUMOperationResponse {
        try await self.contract.v2.rum.operations.replace(rumOperationId: self.rumOperationId, DatadogContracts18.V2.Rum.Operations.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.operations.delete(rumOperationId: self.rumOperationId) }
}
