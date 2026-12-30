public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Logs.Config {
    public struct Archive: Sendable {
        package let contract: DatadogContracts.API
        package let archiveId: String
    }
}

extension Datadog.Path.V2.Logs.Config {
    public func archive(_ archiveId: String) -> Datadog.Path.V2.Logs.Config.Archive { .init(contract: contract, archiveId: archiveId) }
}

extension Datadog.Path.V2.Logs.Config.Archive {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsArchive { try await self.contract.v2.logs.config.archives.get(archiveId: self.archiveId) }

    public func replace(data: Datadog.LogsArchiveCreateRequestDefinition? = nil) async throws(Datadog.Failure) -> Datadog.LogsArchive {
        try await self.contract.v2.logs.config.archives.replace(archiveId: self.archiveId, DatadogContracts14.V2.Logs.Config.Archives.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.logs.config.archives.delete(archiveId: self.archiveId) }
}
