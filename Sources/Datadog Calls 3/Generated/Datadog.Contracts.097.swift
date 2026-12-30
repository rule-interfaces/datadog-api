public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_23
public import Datadog_Types_6

extension Datadog.Path.V2.Logs.Config.Archive {
    public struct Readers: Sendable {
        package let contract: DatadogContracts.API
        package let archiveId: String
    }
}

extension Datadog.Path.V2.Logs.Config.Archive {
    public var readers: Datadog.Path.V2.Logs.Config.Archive.Readers { .init(contract: contract, archiveId: archiveId) }
}

extension Datadog.Path.V2.Logs.Config.Archive.Readers {
    public func list() async throws(Datadog.Failure) -> Datadog.RolesResponse { try await self.contract.v2.logs.config.archives.readers.list(archiveId: self.archiveId) }

    public func create(data: Datadog.RelationshipToRoleData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.logs.config.archives.readers.create(archiveId: self.archiveId, DatadogContracts14.V2.Logs.Config.Archives.Readers.Request.Create(data: data))
    }

    public func delete(data: Datadog.RelationshipToRoleData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.logs.config.archives.readers.delete(archiveId: self.archiveId, DatadogContracts14.V2.Logs.Config.Archives.Readers.Request.Delete(data: data))
    }
}
