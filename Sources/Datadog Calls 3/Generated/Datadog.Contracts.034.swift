public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_7

extension Datadog.Path.V2.Rum.Replay.Playlist {
    public struct Sessions: Sendable {
        package let contract: DatadogContracts.API
        package let playlistId: Int64
    }
}

extension Datadog.Path.V2.Rum.Replay.Playlist {
    public var sessions: Datadog.Path.V2.Rum.Replay.Playlist.Sessions { .init(contract: contract, playlistId: playlistId) }
}

extension Datadog.Path.V2.Rum.Replay.Playlist.Sessions {
    public func list(pageNumber: Int64? = nil, pageSize: Int64? = nil) async throws(Datadog.Failure) -> Datadog.PlaylistsSessionArray {
        try await self.contract.v2.rum.replay.playlists.sessions.list(
            playlistId: self.playlistId,
            DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize)
        )
    }

    public func delete(data: [Datadog.SessionIdData]) async throws(Datadog.Failure) {
        try await self.contract.v2.rum.replay.playlists.sessions.delete(playlistId: self.playlistId, DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.DeletePlaylistIdRequest(data: data))
    }
}
