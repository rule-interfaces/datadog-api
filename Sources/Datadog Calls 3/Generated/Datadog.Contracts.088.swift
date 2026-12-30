public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Logs.Config {
    public struct Archives: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config {
    public var archives: Datadog.Path.V2.Logs.Config.Archives { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Config.Archives {
    public func list() async throws(Datadog.Failure) -> Datadog.LogsArchives { try await self.contract.v2.logs.config.archives.list() }

    public func create(data: Datadog.LogsArchiveCreateRequestDefinition? = nil) async throws(Datadog.Failure) -> Datadog.LogsArchive {
        try await self.contract.v2.logs.config.archives.create(DatadogContracts14.V2.Logs.Config.Archives.Request.Create(data: data))
    }
}
