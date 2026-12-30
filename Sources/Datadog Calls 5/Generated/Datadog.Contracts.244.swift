public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Folder {
    public struct Items: Sendable {
        package let contract: DatadogContracts.API
        package let folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Folder {
    public var items: Datadog.Path.V2.Folder.Items { .init(contract: contract, folderId: folderId) }
}

extension Datadog.Path.V2.Folder.Items {
    public func list() async throws(Datadog.Failure) -> Datadog.FolderItemsResponse { try await self.contract.v2.folders.items.list(folderId: self.folderId) }
}
