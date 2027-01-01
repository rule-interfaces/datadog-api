public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_4
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Folder: Sendable {
        package let contract: DatadogContracts.API
        package let folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func folder(_ folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Folder { .init(contract: contract, folderId: folderId) }
}

extension Datadog.Path.V2.Folder {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.FolderDetailResponse {
        try await self.contract.v2.folders.get(folderId: self.folderId, DatadogContracts4.V2.Folders.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.FolderUpdateData) async throws(Datadog.Failure) -> Datadog.FolderResponse {
        try await self.contract.v2.folders.update(folderId: self.folderId, DatadogContracts4.V2.Folders.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.folders.delete(folderId: self.folderId) }
}
