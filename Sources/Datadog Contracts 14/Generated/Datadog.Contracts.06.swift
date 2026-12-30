public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ArchiveSearches: ArchiveSearches.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ArchiveSearchListResponse
            func create(_ request: DatadogContracts14.V2.Logs.ArchiveSearches.Request.Create) async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse
            func get(archiveSearchId: String) async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse
            func update(archiveSearchId: String, _ request: DatadogContracts14.V2.Logs.ArchiveSearches.Request.Update) async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse
            func cancel(archiveSearchId: String) async throws(Datadog.Failure) -> Datadog.ArchiveSearchResponse
        }
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.ArchiveSearches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/archive_searches"
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/archive_searches"
        HTTP.Body.json(DatadogContracts14.V2.Logs.ArchiveSearches.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/archive_searches"
        \.archiveSearchId
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/logs/archive_searches"
        \.archiveSearchId
        HTTP.Body.json(DatadogContracts14.V2.Logs.ArchiveSearches.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/archive_searches"
        \.archiveSearchId
        "cancel"
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.ArchiveSearches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ArchiveSearchCreateRequestData

        public init(data: Datadog.ArchiveSearchCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.ArchiveSearches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ArchiveSearchRehydrateRequestData

        public init(data: Datadog.ArchiveSearchRehydrateRequestData) {
            self.data = data
        }
    }
}
