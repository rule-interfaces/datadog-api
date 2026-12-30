public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_24

extension Datadog.Path.V2.Rum {
    public struct Operations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var operations: Datadog.Path.V2.Rum.Operations { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Operations {
    public func create(data: Datadog.RUMOperationCreateRequestData) async throws(Datadog.Failure) -> Datadog.RUMOperationResponse {
        try await self.contract.v2.rum.operations.create(DatadogContracts18.V2.Rum.Operations.Request.Create(data: data))
    }
}
