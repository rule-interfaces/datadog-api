public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_11
public import Datadog_Types_3

extension Datadog.Path.V2.Folders.Item.Relationships {
    public struct Parent: Sendable {
        package let contract: DatadogContracts.API
        package let item: String
    }
}

extension Datadog.Path.V2.Folders.Item.Relationships {
    public var parent: Datadog.Path.V2.Folders.Item.Relationships.Parent { .init(contract: contract, item: item) }
}

extension Datadog.Path.V2.Folders.Item.Relationships.Parent {
    public func create(data: Datadog.FolderResourceIdentifier) async throws(Datadog.Failure) -> Datadog.FolderItemParentResponse {
        try await self.contract.v2.folders.items.relationships.parent.create(item: self.item, DatadogContracts9.V2.Folders.Items.Relationships.Parent.Request.Create(data: data))
    }

    public func update(data: Datadog.FolderNullableResourceIdentifier? = nil) async throws(Datadog.Failure) -> Datadog.FolderItemParentResponse {
        try await self.contract.v2.folders.items.relationships.parent.update(item: self.item, DatadogContracts9.V2.Folders.Items.Relationships.Parent.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.FolderItemParentResponse { try await self.contract.v2.folders.items.relationships.parent.delete(item: self.item) }
}
