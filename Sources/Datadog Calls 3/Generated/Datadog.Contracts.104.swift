public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Logs {
    public struct ArchiveSearch: Sendable {
        package let contract: DatadogContracts.API
        package let archiveSearchId: String
    }
}

extension Datadog.Path.V2.Logs {
    public func archiveSearch(_ archiveSearchId: String) -> Datadog.Path.V2.Logs.ArchiveSearch { .init(contract: contract, archiveSearchId: archiveSearchId) }
}

extension Datadog.Path.V2.Logs.ArchiveSearch {
    public func get() async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse { try await self.contract.v2.logs.archiveSearches.get(archiveSearchId: self.archiveSearchId) }

    public func update(data: Datadog.ArchiveSearchRehydrateRequestData) async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse {
        try await self.contract.v2.logs.archiveSearches.update(archiveSearchId: self.archiveSearchId, DatadogContracts14.V2.Logs.ArchiveSearches.Request.Update(data: data))
    }

    public func cancel() async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse { try await self.contract.v2.logs.archiveSearches.cancel(archiveSearchId: self.archiveSearchId) }
}
