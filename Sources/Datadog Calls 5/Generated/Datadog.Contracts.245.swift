public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Folder {
    public struct Relationships: Sendable {
        package let contract: DatadogContracts.API
        package let folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Folder {
    public var relationships: Datadog.Path.V2.Folder.Relationships { .init(contract: contract, folderId: folderId) }
}
