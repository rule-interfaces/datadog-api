public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Replay {
    public struct Playlists: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public var playlists: Datadog.Path.V2.Rum.Replay.Playlists { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Replay.Playlists {
    public func list(filterCreatedByUuid: String? = nil, filterQuery: String? = nil, pageNumber: Int64? = nil, pageSize: Int64? = nil) async throws(Datadog.Failure) -> Datadog.PlaylistArray {
        try await self.contract.v2.rum.replay.playlists.list(
            DatadogContracts10.V2.Rum.Replay.Playlists.Request.ListQuery(filterCreatedByUuid: filterCreatedByUuid, filterQuery: filterQuery, pageNumber: pageNumber, pageSize: pageSize)
        )
    }

    public func create(data: Datadog.PlaylistData) async throws(Datadog.Failure) -> Datadog.Playlist {
        try await self.contract.v2.rum.replay.playlists.create(DatadogContracts10.V2.Rum.Replay.Playlists.Request.Create(data: data))
    }
}
