public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_11
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Folder.Relationships {
    public struct Items: Sendable {
        package let contract: DatadogContracts.API
        package let folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Folder.Relationships {
    public var items: Datadog.Path.V2.Folder.Relationships.Items { .init(contract: contract, folderId: folderId) }
}

extension Datadog.Path.V2.Folder.Relationships.Items {
    public func create(data: [Datadog.FolderItemResourceIdentifier]) async throws(Datadog.Failure) -> Datadog.FolderDetailResponse {
        try await self.contract.v2.folders.relationships.items.create(folderId: self.folderId, DatadogContracts9.V2.Folders.Relationships.Items.Request.Create(data: data))
    }

    public func delete(data: [Datadog.FolderItemResourceIdentifier]) async throws(Datadog.Failure) -> Datadog.FolderDetailResponse {
        try await self.contract.v2.folders.relationships.items.delete(folderId: self.folderId, DatadogContracts9.V2.Folders.Relationships.Items.Request.Delete(data: data))
    }
}
