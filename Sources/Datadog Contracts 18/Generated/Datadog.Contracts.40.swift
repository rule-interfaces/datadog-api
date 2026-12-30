public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Replay.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watches: Watches.Interface, Sendable {
        public protocol Interface {
            func create(sessionId: String, _ request: DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Request.Create) async throws(Datadog.Failure) -> Datadog.Watch
            func delete(sessionId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Watches: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/replay/sessions"
        \.sessionId
        "watches"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/replay/sessions"
        \.sessionId
        "watches"
    }
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Watches {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Replay.Sessions.Watches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WatchData

        public init(data: Datadog.WatchData) {
            self.data = data
        }
    }
}
