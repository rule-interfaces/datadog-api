public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Logs {
    public struct ArchiveSearches: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs {
    public var archiveSearches: Datadog.Path.V2.Logs.ArchiveSearches { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.ArchiveSearches {
    public func list() async throws(Datadog.Failure) -> Datadog.ArchiveSearchListResponse { try await self.contract.v2.logs.archiveSearches.list() }

    public func create(data: Datadog.ArchiveSearchCreateRequestData) async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse {
        try await self.contract.v2.logs.archiveSearches.create(DatadogContracts14.V2.Logs.ArchiveSearches.Request.Create(data: data))
    }
}
