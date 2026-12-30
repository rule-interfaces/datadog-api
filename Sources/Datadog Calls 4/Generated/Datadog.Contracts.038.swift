public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Replay {
    public struct Playlist: Sendable {
        package let contract: DatadogContracts.API
        package let playlistId: Int64
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public func playlist(_ playlistId: Int64) -> Datadog.Path.V2.Rum.Replay.Playlist { .init(contract: contract, playlistId: playlistId) }
}

extension Datadog.Path.V2.Rum.Replay.Playlist {
    public func get() async throws(Datadog.Failure) -> Datadog.Playlist { try await self.contract.v2.rum.replay.playlists.get(playlistId: self.playlistId) }

    public func replace(data: Datadog.PlaylistData) async throws(Datadog.Failure) -> Datadog.Playlist {
        try await self.contract.v2.rum.replay.playlists.replace(playlistId: self.playlistId, DatadogContracts18.V2.Rum.Replay.Playlists.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.replay.playlists.delete(playlistId: self.playlistId) }
}
