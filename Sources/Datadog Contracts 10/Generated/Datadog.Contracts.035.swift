import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Replay.Playlists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(playlistId: Int64, _ query: DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.PlaylistsSessionArray
            func delete(playlistId: Int64, _ request: DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.DeletePlaylistIdRequest) async throws(Datadog.Failure)
            func replace(
                playlistId: Int64,
                sessionId: String,
                _ query: DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.ReplaceQuery
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.PlaylistsSession>
            func delete(playlistId: Int64, sessionId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/replay/playlists"
        \.playlistId
        "sessions"
        HTTP.Query.form(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/replay/playlists"
        \.playlistId
        "sessions"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.DeletePlaylistIdRequest.self)
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rum/replay/playlists"
        \.playlistId
        "sessions"
        \.sessionId
        HTTP.Query.form(DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request.ReplaceQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.PlaylistsSession.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.PlaylistsSession.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.DeletePlaylistIdSessionId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/replay/playlists"
        \.playlistId
        "sessions"
        \.sessionId
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePlaylistIdRequest: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SessionIdData]

        public init(data: [Datadog.SessionIdData]) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Rum.Replay.Playlists.Sessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var ts: Int64
        public var dataSource: String?

        public init(ts: Int64, dataSource: String? = nil) {
            self.ts = ts
            self.dataSource = dataSource
        }
    }
}
