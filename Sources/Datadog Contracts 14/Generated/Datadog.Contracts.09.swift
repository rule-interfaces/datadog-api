public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archives: Archives.Interface, Sendable {
        public protocol Interface {
            var readers: DatadogContracts14.V2.Logs.Config.Archives.Readers { get }
            func list() async throws(Datadog.Failure) -> Datadog.LogsArchives
            func create(_ request: DatadogContracts14.V2.Logs.Config.Archives.Request.Create) async throws(Datadog.Failure) -> Datadog.LogsArchive
            func get(archiveId: String) async throws(Datadog.Failure) -> Datadog.LogsArchive
            func replace(archiveId: String, _ request: DatadogContracts14.V2.Logs.Config.Archives.Request.Replace) async throws(Datadog.Failure) -> Datadog.LogsArchive
            func delete(archiveId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.Archives.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/archives"
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/config/archives"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.Archives.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/archives"
        \.archiveId
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/logs/config/archives"
        \.archiveId
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.Archives.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/logs/config/archives"
        \.archiveId
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.Archives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsArchiveCreateRequestDefinition?

        public init(data: Datadog.LogsArchiveCreateRequestDefinition? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsArchiveCreateRequestDefinition?

        public init(data: Datadog.LogsArchiveCreateRequestDefinition? = nil) {
            self.data = data
        }
    }
}
