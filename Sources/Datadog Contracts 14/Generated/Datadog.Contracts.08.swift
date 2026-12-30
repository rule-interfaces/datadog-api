public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Config.Archives {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Readers: Readers.Interface, Sendable {
        public protocol Interface {
            func list(archiveId: String) async throws(Datadog.Failure) -> Datadog.RolesResponse
            func create(archiveId: String, _ request: DatadogContracts14.V2.Logs.Config.Archives.Readers.Request.Create) async throws(Datadog.Failure)
            func delete(archiveId: String, _ request: DatadogContracts14.V2.Logs.Config.Archives.Readers.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/archives"
        \.archiveId
        "readers"
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/config/archives"
        \.archiveId
        "readers"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.Archives.Readers.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/logs/config/archives"
        \.archiveId
        "readers"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.Archives.Readers.Request.Delete.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToRoleData?

        public init(data: Datadog.RelationshipToRoleData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.Archives.Readers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToRoleData?

        public init(data: Datadog.RelationshipToRoleData? = nil) {
            self.data = data
        }
    }
}
