public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.ReferenceTables {
    public struct Uploads: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ReferenceTables {
    public var uploads: Datadog.Path.V2.ReferenceTables.Uploads { .init(contract: contract) }
}

extension Datadog.Path.V2.ReferenceTables.Uploads {
    public func create(data: Datadog.CreateUploadRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CreateUploadResponse {
        try await self.contract.v2.referenceTables.uploads.create(DatadogContracts17.V2.ReferenceTables.Uploads.Request.Create(data: data))
    }
}
