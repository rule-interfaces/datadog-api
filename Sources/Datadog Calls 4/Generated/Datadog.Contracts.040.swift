public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Rum.Replay.Playlist {
    public struct Session: Sendable {
        package let contract: DatadogContracts.API
        package let playlistId: Int64
        package let sessionId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Playlist {
    public func session(_ sessionId: String) -> Datadog.Path.V2.Rum.Replay.Playlist.Session { .init(contract: contract, playlistId: playlistId, sessionId: sessionId) }
}

extension Datadog.Path.V2.Rum.Replay.Playlist.Session {
    public func replace(ts: Int64, dataSource: String? = nil) async throws(Datadog.Failure) -> Datadog.PlaylistsSession {
        try await self.contract.v2.rum.replay.playlists.sessions.replace(
            playlistId: self.playlistId,
            sessionId: self.sessionId,
            DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.Request.ReplaceQuery(ts: ts, dataSource: dataSource)
        ).body
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.replay.playlists.sessions.delete(playlistId: self.playlistId, sessionId: self.sessionId) }

    public func replaceReply(ts: Int64, dataSource: String? = nil) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.PlaylistsSession> {
        try await self.contract.v2.rum.replay.playlists.sessions.replace(
            playlistId: self.playlistId,
            sessionId: self.sessionId,
            DatadogContracts18.V2.Rum.Replay.Playlists.Sessions.Request.ReplaceQuery(ts: ts, dataSource: dataSource)
        )
    }
}
