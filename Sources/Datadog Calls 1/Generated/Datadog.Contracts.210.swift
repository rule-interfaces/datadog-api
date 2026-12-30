import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct File: Sendable {
        package let contract: DatadogContracts.API
        package let fileId: String
    }
}

extension Datadog.Path.V2.Cost {
    public func file(_ fileId: String) -> Datadog.Path.V2.Cost.File { .init(contract: contract, fileId: fileId) }
}

extension Datadog.Path.V2.Cost.File {
    public func get() async throws(Datadog.Failure) -> Datadog.CustomCostsFileGetResponse { try await self.contract.v2.cost.customCosts.get(fileId: self.fileId) }

    public func update(data: Datadog.CustomCostsFileUpdateData) async throws(Datadog.Failure) -> Datadog.CustomCostsFileUploadResponse {
        try await self.contract.v2.cost.customCosts.update(fileId: self.fileId, DatadogContracts6.V2.Cost.CustomCosts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.customCosts.delete(fileId: self.fileId) }
}
