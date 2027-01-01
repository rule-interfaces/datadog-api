public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts1.V2.Actions.Connections.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateActionConnectionResponse
            func get(connectionId: String) async throws(Datadog.Failure) -> Datadog.GetActionConnectionResponse
            func update(connectionId: String, _ request: DatadogContracts1.V2.Actions.Connections.Request.Update) async throws(Datadog.Failure) -> Datadog.UpdateActionConnectionResponse
            func delete(connectionId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.Actions.Connections: HTTP.Interface {}

extension DatadogContracts1.V2.Actions.Connections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/actions/connections"
        HTTP.Body.json(DatadogContracts1.V2.Actions.Connections.Request.Create.self)
    }
}

extension DatadogContracts1.V2.Actions.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/actions/connections"
        \.connectionId
    }
}

extension DatadogContracts1.V2.Actions.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/actions/connections"
        \.connectionId
        HTTP.Body.json(DatadogContracts1.V2.Actions.Connections.Request.Update.self)
    }
}

extension DatadogContracts1.V2.Actions.Connections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/actions/connections"
        \.connectionId
    }
}

extension DatadogContracts1.V2.Actions.Connections {
    public enum Request {}
}

extension DatadogContracts1.V2.Actions.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ActionConnectionData

        public init(data: Datadog.ActionConnectionData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.Actions.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ActionConnectionDataUpdate

        public init(data: Datadog.ActionConnectionDataUpdate) {
            self.data = data
        }
    }
}
