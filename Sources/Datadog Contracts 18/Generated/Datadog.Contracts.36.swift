import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Replay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Playlists: Playlists.Interface, Sendable {
        public protocol Interface {
            var sessions: DatadogContracts18.V2.Rum.Replay.Playlists.Sessions { get }
            func list(_ query: DatadogContracts18.V2.Rum.Replay.Playlists.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.PlaylistArray
            func create(_ request: DatadogContracts18.V2.Rum.Replay.Playlists.Request.Create) async throws(Datadog.Failure) -> Datadog.Playlist
            func get(playlistId: Int64) async throws(Datadog.Failure) -> Datadog.Playlist
            func replace(playlistId: Int64, _ request: DatadogContracts18.V2.Rum.Replay.Playlists.Request.Replace) async throws(Datadog.Failure) -> Datadog.Playlist
            func delete(playlistId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Replay.Playlists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/replay/playlists"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Replay.Playlists.Request.ListQuery.self)
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/replay/playlists"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Replay.Playlists.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/replay/playlists"
        \.playlistId
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rum/replay/playlists"
        \.playlistId
        HTTP.Body.json(DatadogContracts18.V2.Rum.Replay.Playlists.Request.Replace.self)
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/replay/playlists"
        \.playlistId
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[created_by_uuid]")
        public var filterCreatedByUuid: String?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(filterCreatedByUuid: String? = nil, filterQuery: String? = nil, pageNumber: Int64? = nil, pageSize: Int64? = nil) {
            self.filterCreatedByUuid = filterCreatedByUuid
            self.filterQuery = filterQuery
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PlaylistData

        public init(data: Datadog.PlaylistData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Playlists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PlaylistData

        public init(data: Datadog.PlaylistData) {
            self.data = data
        }
    }
}
