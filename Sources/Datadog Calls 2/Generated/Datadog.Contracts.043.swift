public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct Folders: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var folders: Datadog.Path.V2.Folders { .init(contract: contract) }
}

extension Datadog.Path.V2.Folders {
    public func list(
        filterFavorited: Bool? = nil,
        filterQ: String? = nil,
        filterAuthorId: String? = nil,
        filterTeamId: String? = nil,
        filterRootOnly: Bool? = nil,
        filterResourceId: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.FolderListResponse {
        try await self.contract.v2.folders.list(
            DatadogContracts9.V2.Folders.Request.ListQuery(
                filterFavorited: filterFavorited,
                filterQ: filterQ,
                filterAuthorId: filterAuthorId,
                filterTeamId: filterTeamId,
                filterRootOnly: filterRootOnly,
                filterResourceId: filterResourceId,
                pageNumber: pageNumber,
                pageSize: pageSize,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.FolderCreateData) async throws(Datadog.Failure) -> Datadog.FolderResponse {
        try await self.contract.v2.folders.create(DatadogContracts9.V2.Folders.Request.Create(data: data))
    }
}
