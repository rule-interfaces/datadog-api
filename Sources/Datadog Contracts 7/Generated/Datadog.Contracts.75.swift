public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaintenanceWindows: MaintenanceWindows.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.MaintenanceWindowsResponse
            func create(_ request: DatadogContracts7.V2.MaintenanceWindows.Request.Create) async throws(Datadog.Failure) -> Datadog.MaintenanceWindowResponse
            func update(maintenanceWindowId: String, _ request: DatadogContracts7.V2.MaintenanceWindows.Request.Update) async throws(Datadog.Failure) -> Datadog.MaintenanceWindowResponse
            func delete(maintenanceWindowId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.MaintenanceWindows: HTTP.Interface {}

extension DatadogContracts7.V2.MaintenanceWindows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/maintenance_windows"
    }
}

extension DatadogContracts7.V2.MaintenanceWindows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/maintenance_windows"
        HTTP.Body.json(DatadogContracts7.V2.MaintenanceWindows.Request.Create.self)
    }
}

extension DatadogContracts7.V2.MaintenanceWindows.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/maintenance_windows"
        \.maintenanceWindowId
        HTTP.Body.json(DatadogContracts7.V2.MaintenanceWindows.Request.Update.self)
    }
}

extension DatadogContracts7.V2.MaintenanceWindows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/maintenance_windows"
        \.maintenanceWindowId
    }
}

extension DatadogContracts7.V2.MaintenanceWindows {
    public enum Request {}
}

extension DatadogContracts7.V2.MaintenanceWindows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceWindowCreate

        public init(data: Datadog.MaintenanceWindowCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.MaintenanceWindows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceWindowUpdate

        public init(data: Datadog.MaintenanceWindowUpdate) {
            self.data = data
        }
    }
}
